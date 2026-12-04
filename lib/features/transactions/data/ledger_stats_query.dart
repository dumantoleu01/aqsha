import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/enums.dart';

/// Сводные запросы по операциям: последняя автозапись, частота категорий,
/// расходы по месяцам года.
class LedgerStatsQuery {
  LedgerStatsQuery(this._db);

  final AppDatabase _db;

  $TransactionsTable get _t => _db.transactions;

  Expression<bool> get _confirmed =>
      _t.status.equalsValue(TransactionStatus.confirmed);

  /// Дата самой свежей автозаписи (Apple Pay или пуш банка).
  Stream<DateTime?> watchLatestAutoCaptureAt() {
    final Expression<DateTime> latest = _t.date.max();
    final JoinedSelectStatement<$TransactionsTable, TransactionRow> query =
        _db.selectOnly(_t)
          ..addColumns(<Expression<Object>>[latest])
          ..where(
            _t.source.equalsValue(TransactionSource.walletPay) |
                _t.source.equalsValue(TransactionSource.autoPush),
          );
    return query.watchSingle().map((TypedResult r) => r.read(latest));
  }

  /// Число подтверждённых операций типа [type] по категориям с [since].
  Future<Map<int, int>> countConfirmedByCategory({
    required DateTime since,
    required EntryType type,
  }) async {
    final Expression<int> count = _t.id.count();
    final List<TypedResult> rows =
        await (_db.selectOnly(_t)
              ..addColumns(<Expression<Object>>[_t.categoryId, count])
              ..where(
                _t.categoryId.isNotNull() &
                    _t.type.equalsValue(type) &
                    _confirmed &
                    _t.date.isBiggerOrEqualValue(since),
              )
              ..groupBy(<Expression<Object>>[_t.categoryId]))
            .get();
    return <int, int>{
      for (final TypedResult r in rows) r.read(_t.categoryId)!: r.read(count)!,
    };
  }

  /// Подтверждённые расходы года [year] по месяцам (1…12). Месяц считается
  /// по местному времени — поэтому суммируется здесь, а не `strftime` в SQL
  /// (он видит даты в UTC).
  Future<Map<int, int>> expenseByMonth(int year) async {
    final List<TypedResult> rows =
        await (_db.selectOnly(_t)
              ..addColumns(<Expression<Object>>[_t.date, _t.amountMinor])
              ..where(
                _confirmed &
                    _t.type.equalsValue(EntryType.expense) &
                    _t.date.isBiggerOrEqualValue(DateTime(year)) &
                    _t.date.isSmallerThanValue(DateTime(year + 1)),
              ))
            .get();
    final Map<int, int> byMonth = <int, int>{};
    for (final TypedResult r in rows) {
      byMonth.update(
        r.read(_t.date)!.month,
        (int sum) => sum + r.read(_t.amountMinor)!,
        ifAbsent: () => r.read(_t.amountMinor)!,
      );
    }
    return byMonth;
  }
}
