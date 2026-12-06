import 'package:injectable/injectable.dart';

import '../../transactions/domain/transaction.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'table_entry_draft.dart';
import 'table_import_plan.dart';

/// Какие строки CSV уже есть в базе.
///
/// Строка — дубль, если её уже импортировали (тот же `importHash`, как у
/// выписки Kaspi), или в базе есть такая же запись: та же минута, сумма,
/// тип, заметка и место — так свой экспорт можно загрузить обратно в ту же
/// базу без дублей. Одна запись в базе закрывает одну строку.
@lazySingleton
class FindTableDuplicates {
  FindTableDuplicates(this._transactions);

  final TransactionsRepository _transactions;

  /// Сколько хэшей спрашивать за раз (лимит переменных SQLite).
  static const int _chunk = 500;

  /// Индексы [entries], которые импортировать не нужно.
  Future<Set<int>> call(List<TableImportEntry> entries) async {
    if (entries.isEmpty) return <int>{};
    final List<String> hashes = <String>[
      for (final TableImportEntry e in entries) e.draft.importHash,
    ];
    final Set<String> imported = <String>{};
    for (int i = 0; i < hashes.length; i += _chunk) {
      imported.addAll(
        await _transactions.findExistingHashes(
          hashes.sublist(i, (i + _chunk).clamp(0, hashes.length)),
        ),
      );
    }
    final Map<String, int> existing = await _existingSignatures(entries);

    final Set<int> duplicates = <int>{};
    for (final (int i, TableImportEntry e) in entries.indexed) {
      if (imported.contains(hashes[i])) {
        duplicates.add(i);
        continue;
      }
      final String signature = _signature(
        e.draft.date,
        e.draft.amountMinor,
        e.draft.type.index,
        e.draft.note,
        e.draft.merchant,
      );
      final int left = existing[signature] ?? 0;
      if (left == 0) continue;
      existing[signature] = left - 1;
      duplicates.add(i);
    }
    return duplicates;
  }

  /// Записи базы за дни файла: подпись → сколько таких.
  Future<Map<String, int>> _existingSignatures(
    List<TableImportEntry> entries,
  ) async {
    final List<DateTime> dates =
        entries.map((TableImportEntry e) => e.draft.date).toList()..sort();
    final DateTime first = dates.first;
    final DateTime last = dates.last;
    final List<Transaction> found = await _transactions.findInRange(
      from: DateTime(first.year, first.month, first.day),
      to: DateTime(last.year, last.month, last.day + 1),
    );
    final Map<String, int> signatures = <String, int>{};
    for (final Transaction t in found) {
      final String s = _signature(
        t.date,
        t.amountMinor,
        t.type.index,
        t.note,
        t.merchant,
      );
      signatures[s] = (signatures[s] ?? 0) + 1;
    }
    return signatures;
  }

  static String _signature(
    DateTime date,
    int amountMinor,
    int type,
    String? note,
    String? merchant,
  ) => <Object>[
    sameMinuteKey(date),
    amountMinor,
    type,
    normalizeImportName(note),
    normalizeImportName(merchant),
  ].join('|');
}
