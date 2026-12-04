import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../transactions/domain/transaction.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'parsed_entry.dart';

/// Сверка выписки с тем, что уже есть в базе.
///
/// Строка выписки — дубль, если её уже импортировали (тот же `importHash`)
/// или её уже записала автозапись: та же сумма и тип, дата ±1 день.
/// Автозапись, которую поправили на перевод, для выписки — списание: она
/// закрывает строку расхода. Одна автозапись закрывает только одну строку.
@lazySingleton
class FindImportDuplicates {
  FindImportDuplicates(this._transactions);

  final TransactionsRepository _transactions;

  static const Set<TransactionSource> _autoSources = <TransactionSource>{
    TransactionSource.autoPush,
    TransactionSource.walletPay,
  };

  /// Индексы строк [entries], которые импортировать не нужно.
  Future<Set<int>> call(List<ParsedEntry> entries) async {
    if (entries.isEmpty) return <int>{};
    final Set<String> imported = await _transactions.findExistingHashes(
      entries.map((ParsedEntry e) => e.importHash).toList(),
    );
    final List<Transaction> autos = await _autoRecordsAround(entries);

    final Set<int> duplicates = <int>{};
    for (int i = 0; i < entries.length; i++) {
      final ParsedEntry e = entries[i];
      if (imported.contains(e.importHash)) {
        duplicates.add(i);
        continue;
      }
      final int match = autos.indexWhere((Transaction t) => _sameSpend(t, e));
      if (match < 0) continue;
      autos.removeAt(match);
      duplicates.add(i);
    }
    return duplicates;
  }

  Future<List<Transaction>> _autoRecordsAround(
    List<ParsedEntry> entries,
  ) async {
    final List<DateTime> days =
        entries.map((ParsedEntry e) => _day(e.date)).toList()..sort();
    final List<Transaction> found = await _transactions.findInRange(
      from: days.first.subtract(const Duration(days: 1)),
      to: days.last.add(const Duration(days: 2)),
    );
    return found
        .where((Transaction t) => _autoSources.contains(t.source))
        .toList()
      ..sort((Transaction a, Transaction b) => a.date.compareTo(b.date));
  }

  static bool _sameSpend(Transaction t, ParsedEntry e) =>
      t.amountMinor == e.amountMinor &&
      _statementType(t) == e.type &&
      _daysBetween(t.date, e.date) <= 1;

  /// Как запись выглядит в выписке её счёта: перевод — списание.
  static EntryType _statementType(Transaction t) =>
      t.type == EntryType.transfer ? EntryType.expense : t.type;

  static int _daysBetween(DateTime a, DateTime b) =>
      _utcDay(a).difference(_utcDay(b)).inDays.abs();

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  static DateTime _utcDay(DateTime d) => DateTime.utc(d.year, d.month, d.day);
}
