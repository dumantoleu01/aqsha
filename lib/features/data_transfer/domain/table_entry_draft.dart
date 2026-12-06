import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';

part 'table_entry_draft.freezed.dart';

/// Строка CSV, разобранная в операцию: счёт и категория — ещё именами из
/// файла, сумма — в тиынах без знака (знак — в [type]).
@freezed
abstract class TableEntryDraft with _$TableEntryDraft {
  const TableEntryDraft._();

  const factory TableEntryDraft({
    required DateTime date,
    required int amountMinor,
    required EntryType type,
    String? category,
    String? account,
    String? transferAccount,
    String? note,
    String? merchant,
  }) = _TableEntryDraft;

  /// Сигнатура для защиты от повторного импорта того же файла: минута,
  /// сумма, тип, заметка, место и категория (без учёта регистра и пробелов
  /// по краям). Счёт не входит: счёт по умолчанию на экране можно поменять.
  String get importHash => <Object>[
    'csv',
    sameMinuteKey(date),
    amountMinor,
    type.index,
    normalizeImportName(note),
    normalizeImportName(merchant),
    normalizeImportName(category),
  ].join('|');
}

/// Имя для сравнения: без пробелов по краям, строчными, «ё» как «е».
String normalizeImportName(String? name) =>
    (name ?? '').trim().toLowerCase().replaceAll('ё', 'е');

/// Дата с точностью до минуты (в CSV секунд нет).
String sameMinuteKey(DateTime d) =>
    '${d.year}-${d.month}-${d.day}T${d.hour}:${d.minute}';
