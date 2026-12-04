import 'dart:ui' show Locale;

import '../../../core/enums.dart';
import '../../../core/ui/date_labels.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../l10n/app_localizations.dart';
import '../../transactions/presentation/widgets/search_filter_chips.dart';
import '../domain/csv_columns.dart';
import '../domain/csv_export.dart';
import '../domain/csv_export_period.dart';
import '../domain/csv_rows.dart';
import 'cubit/csv_export_state.dart';

/// Подписи экспорта на языке [languageCode] — из ARB.
CsvExportLabels csvExportLabels(AppLocalizations l, String languageCode) =>
    CsvExportLabels(
      languageCode: languageCode,
      headers: <AqshaCsvColumn, String>{
        for (final AqshaCsvColumn c in AqshaCsvColumn.values)
          c: _columnHeader(l, c),
      },
      types: <EntryType, String>{
        for (final EntryType t in EntryType.values) t: entryTypeLabel(l, t),
      },
      sources: <TransactionSource, String>{
        for (final TransactionSource s in TransactionSource.values)
          s: sourceLabel(l, s),
      },
    );

/// Заголовки своего экспорта на обоих языках — чтобы узнать файл Aqsha,
/// даже если его выгрузили на другом языке.
List<List<String>> aqshaCsvHeaderSets() => <List<String>>[
  for (final String code in <String>['ru', 'kk'])
    csvExportLabels(lookupAppLocalizations(Locale(code)), code).headerRow,
];

String _columnHeader(AppLocalizations l, AqshaCsvColumn c) => switch (c) {
  AqshaCsvColumn.date => l.csvDate,
  AqshaCsvColumn.time => l.csvTime,
  AqshaCsvColumn.type => l.csvType,
  AqshaCsvColumn.amount => l.csvAmount,
  AqshaCsvColumn.currency => l.csvCurrency,
  AqshaCsvColumn.account => l.csvAccount,
  AqshaCsvColumn.transferAccount => l.csvTransferAccount,
  AqshaCsvColumn.category => l.csvCategory,
  AqshaCsvColumn.note => l.csvNote,
  AqshaCsvColumn.merchant => l.csvMerchant,
  AqshaCsvColumn.source => l.csvSource,
};

/// «Поле Aqsha» в выпадающем списке.
String csvFieldLabel(AppLocalizations l, CsvField f) => switch (f) {
  CsvField.date => l.csvDate,
  CsvField.time => l.csvTime,
  CsvField.amount => l.csvAmount,
  CsvField.type => l.csvType,
  CsvField.category => l.csvCategory,
  CsvField.account => l.csvAccount,
  CsvField.transferAccount => l.csvTransferAccount,
  CsvField.note => l.csvNote,
  CsvField.merchant => l.csvMerchant,
  CsvField.skip => l.csvSkipField,
};

/// Чип узнанного файла: «Aqsha», «Monefy», «CSV».
String csvPresetLabel(AppLocalizations l, CsvPreset p) => switch (p) {
  CsvPreset.aqsha => 'Aqsha',
  CsvPreset.monefy => 'Monefy',
  CsvPreset.generic => l.csvPresetGeneric,
};

/// «без даты: 1, уже есть в Aqsha: 3»; пропусков нет — `null`.
String? csvSkippedText(AppLocalizations l, Map<CsvSkipReason, int> skipped) {
  if (skipped.isEmpty) return null;
  return <String>[
    for (final CsvSkipReason r in CsvSkipReason.values)
      if ((skipped[r] ?? 0) > 0)
        switch (r) {
          CsvSkipReason.noDate => l.csvImpSkipNoDate(skipped[r]!),
          CsvSkipReason.noAmount => l.csvImpSkipNoAmount(skipped[r]!),
          CsvSkipReason.noTransferAccount => l.csvImpSkipNoTransfer(
            skipped[r]!,
          ),
          CsvSkipReason.duplicate => l.csvImpSkipDuplicate(skipped[r]!),
        },
  ].join(', ');
}

/// Пункт списка периодов: «Этот год», «Прошлый год», «Всё время»,
/// «Свой период».
String csvPeriodOption(AppLocalizations l, CsvExportPeriod p) => switch (p) {
  CsvExportPeriod.thisYear => l.dataPeriodThisYear,
  CsvExportPeriod.lastYear => l.dataPeriodLastYear,
  CsvExportPeriod.allTime => l.dataPeriodAll,
  CsvExportPeriod.custom => l.dataPeriodCustom,
};

/// Чип периода: «2026 год», «Всё время», «1–31 марта».
String csvPeriodChip(
  AppLocalizations l,
  CsvExportState s, {
  required DateTime today,
  required String lang,
}) => switch (s.period) {
  CsvExportPeriod.thisYear => l.dataPeriodYear(today.year),
  CsvExportPeriod.lastYear => l.dataPeriodYear(today.year - 1),
  CsvExportPeriod.allTime => l.dataPeriodAll,
  CsvExportPeriod.custom => dayRangeText(
    s.customStart ?? today,
    s.customEnd ?? today,
    lang,
    today: today,
  ),
};
