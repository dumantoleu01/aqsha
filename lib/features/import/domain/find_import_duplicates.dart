import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../transactions/domain/transaction.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'parsed_entry.dart';

/// Сверка выписки с тем, что уже есть в базе.
///
/// Строка выписки — дубль, если её уже импортировали (тот же `importHash`),
/// если это перевод её счёта (у списания — с него, у пополнения — на него),
/// ручная запись её счёта (та же сумма и тип) или её уже записала
/// автозапись: та же сумма и тип, счёт любой. Дата везде ±1 день.
/// Автозапись, которую поправили на перевод, для выписки — списание: она
/// закрывает строку расхода. Одна запись закрывает только одну строку.
@lazySingleton
class FindImportDuplicates {
  FindImportDuplicates(this._transactions);

  final TransactionsRepository _transactions;

  static const Set<TransactionSource> _autoSources = <TransactionSource>{
    TransactionSource.autoPush,
    TransactionSource.walletPay,
  };

  /// Индексы строк [entries], которые импортировать не нужно.
  /// [accounts] — счёт каждой строки; `null` или нет — счёт ещё не создан.
  Future<Set<int>> call(
    List<ParsedEntry> entries, {
    List<int?> accounts = const <int?>[],
  }) async {
    if (entries.isEmpty) return <int>{};
    final Set<String> imported = await _transactions.findExistingHashes(
      entries.map((ParsedEntry e) => e.importHash).toList(),
    );
    final List<Transaction> around = await _recordsAround(entries);

    final Set<int> duplicates = <int>{};
    for (int i = 0; i < entries.length; i++) {
      final ParsedEntry e = entries[i];
      if (imported.contains(e.importHash)) {
        duplicates.add(i);
        continue;
      }
      final int? account = i < accounts.length ? accounts[i] : null;
      int match = account == null
          ? -1
          : around.indexWhere((Transaction t) => _ownRecord(t, e, account));
      if (match < 0) match = around.indexWhere((Transaction t) => _auto(t, e));
      if (match < 0) continue;
      around.removeAt(match);
      duplicates.add(i);
    }
    return duplicates;
  }

  Future<List<Transaction>> _recordsAround(List<ParsedEntry> entries) async {
    final List<DateTime> days =
        entries.map((ParsedEntry e) => _day(e.date)).toList()..sort();
    final List<Transaction> found = await _transactions.findInRange(
      from: days.first.subtract(const Duration(days: 1)),
      to: days.last.add(const Duration(days: 2)),
    );
    return found
      ..sort((Transaction a, Transaction b) => a.date.compareTo(b.date));
  }

  /// Запись счёта [account], которую повторяет строка: перевод в ту же
  /// сторону или расход / доход, добавленный руками.
  static bool _ownRecord(Transaction t, ParsedEntry e, int account) =>
      _ownTransfer(t, e, account) || _ownManual(t, e, account);

  static bool _ownManual(Transaction t, ParsedEntry e, int account) =>
      t.source == TransactionSource.manual &&
      t.accountId == account &&
      t.type == e.type &&
      _near(t, e);

  /// Перевод счёта [account] в ту же сторону, что и строка.
  static bool _ownTransfer(Transaction t, ParsedEntry e, int account) =>
      t.type == EntryType.transfer &&
      _near(t, e) &&
      switch (e.type) {
        EntryType.expense => t.accountId == account,
        EntryType.income => t.transferAccountId == account,
        EntryType.transfer => false,
      };

  static bool _auto(Transaction t, ParsedEntry e) =>
      _autoSources.contains(t.source) &&
      _statementType(t) == e.type &&
      _near(t, e);

  static bool _near(Transaction t, ParsedEntry e) =>
      t.amountMinor == e.amountMinor && _daysBetween(t.date, e.date) <= 1;

  /// Как запись выглядит в выписке её счёта: перевод — списание.
  static EntryType _statementType(Transaction t) =>
      t.type == EntryType.transfer ? EntryType.expense : t.type;

  static int _daysBetween(DateTime a, DateTime b) =>
      _utcDay(a).difference(_utcDay(b)).inDays.abs();

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  static DateTime _utcDay(DateTime d) => DateTime.utc(d.year, d.month, d.day);
}
