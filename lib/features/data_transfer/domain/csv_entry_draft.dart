import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums.dart';

part 'csv_entry_draft.freezed.dart';

/// Строка CSV, разобранная в операцию: счёт и категория — ещё именами из
/// файла, сумма — в тиынах без знака (знак — в [type]).
@freezed
abstract class CsvEntryDraft with _$CsvEntryDraft {
  const CsvEntryDraft._();

  const factory CsvEntryDraft({
    required DateTime date,
    required int amountMinor,
    required EntryType type,
    String? category,
    String? account,
    String? transferAccount,
    String? note,
    String? merchant,
  }) = _CsvEntryDraft;

  /// Сигнатура для защиты от повторного импорта того же файла: минута,
  /// сумма, тип, заметка, место и категория (без учёта регистра и пробелов
  /// по краям). Счёт не входит: счёт по умолчанию на экране можно поменять.
  String get importHash => <Object>[
    'csv',
    sameMinuteKey(date),
    amountMinor,
    type.index,
    normalizeCsvName(note),
    normalizeCsvName(merchant),
    normalizeCsvName(category),
  ].join('|');
}

/// Имя для сравнения: без пробелов по краям, строчными, «ё» как «е».
String normalizeCsvName(String? name) =>
    (name ?? '').trim().toLowerCase().replaceAll('ё', 'е');

/// Дата с точностью до минуты (в CSV секунд нет).
String sameMinuteKey(DateTime d) =>
    '${d.year}-${d.month}-${d.day}T${d.hour}:${d.minute}';
