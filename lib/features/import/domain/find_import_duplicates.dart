import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../transactions/domain/transaction.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'parsed_entry.dart';

/// Строки выписки, которые импортировать не нужно, и черновики среди
/// закрывших их записей: номер строки → id черновика.
typedef ImportDuplicates = ({Set<int> rows, Map<int, int> drafts});

/// Сторона записи, которую закрывает одна строка выписки: у перевода их
/// две — списание со счёта и пополнение другого, у расхода и дохода одна.
typedef _Side = ({Transaction t, EntryType type});

/// Сверка выписки с тем, что уже есть в базе.
///
/// Строка выписки — дубль, если её уже импортировали (тот же `importHash`),
/// если это перевод её счёта (у списания — с него, у пополнения — на него),
/// ручная или загруженная раньше запись её счёта (та же сумма и тип —
/// описание банк в другой выписке пишет иначе) или её уже записала
/// автозапись: та же сумма и тип, счёт любой. Дата везде ±1 день.
/// Автозапись, которую поправили на перевод, для выписки — списание: она
/// закрывает строку расхода. Одна сторона записи закрывает только одну
/// строку (у перевода их две: списание и пополнение); найденные по хэшу
/// заняты раньше остальных. Черновик автозаписи, который закрыл строку,
/// банк подтвердил — его id в [ImportDuplicates.drafts].
@lazySingleton
class FindImportDuplicates {
  FindImportDuplicates(this._transactions);

  final TransactionsRepository _transactions;

  static const Set<TransactionSource> _autoSources = <TransactionSource>{
    TransactionSource.autoPush,
    TransactionSource.walletPay,
  };

  static const Set<TransactionSource> _ownSources = <TransactionSource>{
    TransactionSource.manual,
    TransactionSource.import,
  };

  /// Дубли среди строк [entries] и черновики, которые их закрыли.
  /// [accounts] — счёт каждой строки; `null` или нет — счёт ещё не создан.
  Future<ImportDuplicates> call(
    List<ParsedEntry> entries, {
    List<int?> accounts = const <int?>[],
  }) async {
    final ImportDuplicates found = (rows: <int>{}, drafts: <int, int>{});
    if (entries.isEmpty) return found;
    final Set<String> imported = await _transactions.findExistingHashes(
      entries.map((ParsedEntry e) => e.importHash).toList(),
    );
    final List<_Side> sides = _sides(await _recordsAround(entries));

    for (final (int i, ParsedEntry e) in entries.indexed) {
      if (!imported.contains(e.importHash)) continue;
      found.rows.add(i);
      _note(
        found,
        i,
        _take(sides, e, (Transaction t) => t.importHash == e.importHash),
      );
    }
    for (final (int i, ParsedEntry e) in entries.indexed) {
      if (found.rows.contains(i)) continue;
      final int? account = i < accounts.length ? accounts[i] : null;
      final Transaction? record =
          (account == null
              ? null
              : _take(
                  sides,
                  e,
                  (Transaction t) => _ownRecord(t, e, account),
                )) ??
          _take(sides, e, (Transaction t) => _auto(t, e));
      if (record == null) continue;
      found.rows.add(i);
      _note(found, i, record);
    }
    return found;
  }

  /// Строку [row] закрыл черновик [t] — запоминаем его.
  static void _note(ImportDuplicates found, int row, Transaction? t) {
    if (t == null || t.status != TransactionStatus.draft) return;
    found.drafts[row] = t.id;
  }

  static List<_Side> _sides(List<Transaction> records) => <_Side>[
    for (final Transaction t in records)
      if (t.type == EntryType.transfer) ...<_Side>[
        (t: t, type: EntryType.expense),
        (t: t, type: EntryType.income),
      ] else
        (t: t, type: t.type),
  ];

  /// Убирает из [sides] первую сторону типа строки [e], чья запись под
  /// [test], и возвращает эту запись (`null` — такой нет).
  static Transaction? _take(
    List<_Side> sides,
    ParsedEntry e,
    bool Function(Transaction t) test,
  ) {
    final int at = sides.indexWhere((_Side s) => s.type == e.type && test(s.t));
    if (at < 0) return null;
    return sides.removeAt(at).t;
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
  /// сторону или расход / доход, добавленный руками или из выписки.
  static bool _ownRecord(Transaction t, ParsedEntry e, int account) =>
      _ownTransfer(t, e, account) || _ownEntry(t, e, account);

  static bool _ownEntry(Transaction t, ParsedEntry e, int account) =>
      _ownSources.contains(t.source) &&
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
