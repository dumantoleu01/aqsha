import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../transactions/domain/transaction.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'card_target.dart';
import 'pair_statement_transfers.dart';
import 'statement_group.dart';
import 'statement_pairs.dart';
import 'statement_row.dart';
import 'transfer_words.dart';

/// Запись другого своего счёта — вторая сторона перевода строки выписки.
typedef StatementCounterpart = ({
  int transactionId,
  int accountId,
  DateTime date,
  EntryType type,
});

/// Переводы между банками: строка выписки, похожая на перевод (без пары в
/// выписке и не дубль), находит уже записанную операцию другого своего
/// счёта — обратную по направлению, с той же суммой, ±1 день, не перевод,
/// со словами перевода в заметке или месте. Берётся ближайшая по дате;
/// каждая запись достаётся одной строке.
@lazySingleton
class FindTransferCounterparts {
  FindTransferCounterparts(this._transactions);

  final TransactionsRepository _transactions;

  Future<Map<StatementRowRef, StatementCounterpart>> call(
    List<StatementGroup> groups,
  ) async {
    final List<(StatementRowRef, int?)> rows = _candidates(groups);
    if (rows.isEmpty) return <StatementRowRef, StatementCounterpart>{};
    final List<DateTime> days = <DateTime>[
      for (final (StatementRowRef r, int? _) in rows)
        _row(groups, r).entry.date,
    ]..sort();
    final List<Transaction> records =
        (await _transactions.findInRange(
              from: _day(days.first).subtract(const Duration(days: 1)),
              to: _day(days.last).add(const Duration(days: 2)),
            ))
            .where(
              (Transaction t) =>
                  t.type != EntryType.transfer &&
                  looksLikeTransferText('${t.note ?? ''} ${t.merchant ?? ''}'),
            )
            .toList();
    final Map<StatementRowRef, StatementCounterpart> found =
        <StatementRowRef, StatementCounterpart>{};
    for (final (StatementRowRef ref, int? account) in rows) {
      final StatementRow r = _row(groups, ref);
      Transaction? best;
      for (final Transaction t in records) {
        if (!_fits(t, r, account)) continue;
        if (best == null || _gap(t, r) < _gap(best, r)) best = t;
      }
      if (best == null) continue;
      records.remove(best);
      found[ref] = (
        transactionId: best.id,
        accountId: best.accountId,
        date: best.date,
        type: best.type,
      );
    }
    return found;
  }

  /// Строки, которым ищем пару, и их счёт (`null` — счёт ещё не создан).
  static List<(StatementRowRef, int?)> _candidates(
    List<StatementGroup> groups,
  ) => <(StatementRowRef, int?)>[
    for (final (int card, StatementGroup g) in groups.indexed)
      if (!g.skipped)
        for (final (int row, StatementRow r) in g.rows.indexed)
          if (!r.isDuplicate &&
              looksLikeTransfer(r.entry) &&
              activePartner(groups, (card: card, row: row)) == null)
            (
              (card: card, row: row),
              switch (g.target) {
                ExistingCardAccount(:final int accountId) => accountId,
                _ => null,
              },
            ),
  ];

  static bool _fits(Transaction t, StatementRow r, int? account) =>
      t.accountId != account &&
      t.amountMinor == r.entry.amountMinor &&
      t.type != r.entry.type &&
      _gap(t, r) <= 1;

  static int _gap(Transaction t, StatementRow r) => DateTime.utc(
    t.date.year,
    t.date.month,
    t.date.day,
  ).difference(_utc(r.entry.date)).inDays.abs();

  static DateTime _utc(DateTime d) => DateTime.utc(d.year, d.month, d.day);

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  static StatementRow _row(List<StatementGroup> groups, StatementRowRef r) =>
      groups[r.card].rows[r.row];
}
