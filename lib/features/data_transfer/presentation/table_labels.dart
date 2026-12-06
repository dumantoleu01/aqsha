import 'dart:ui' show Locale;

import '../../../core/enums.dart';
import '../../../core/ui/date_labels.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../l10n/app_localizations.dart';
import '../../transactions/presentation/widgets/search_filter_chips.dart';
import '../domain/import_table.dart';
import '../domain/table_columns.dart';
import '../domain/table_export_labels.dart';
import '../domain/table_export_period.dart';
import '../domain/table_rows.dart';
import 'cubit/table_export_state.dart';

/// Подписи экспорта на языке [languageCode] — из ARB.
TableExportLabels tableExportLabels(AppLocalizations l, String languageCode) =>
    TableExportLabels(
      languageCode: languageCode,
      headers: <AqshaColumn, String>{
        for (final AqshaColumn c in AqshaColumn.values) c: _columnHeader(l, c),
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
List<List<String>> aqshaHeaderSets() => <List<String>>[
  for (final String code in <String>['ru', 'kk'])
    tableExportLabels(lookupAppLocalizations(Locale(code)), code).headerRow,
];

String _columnHeader(AppLocalizations l, AqshaColumn c) => switch (c) {
  AqshaColumn.date => l.csvDate,
  AqshaColumn.time => l.csvTime,
  AqshaColumn.type => l.csvType,
  AqshaColumn.amount => l.csvAmount,
  AqshaColumn.currency => l.csvCurrency,
  AqshaColumn.account => l.csvAccount,
  AqshaColumn.transferAccount => l.csvTransferAccount,
  AqshaColumn.category => l.csvCategory,
  AqshaColumn.note => l.csvNote,
  AqshaColumn.merchant => l.csvMerchant,
  AqshaColumn.source => l.csvSource,
};

/// «Поле Aqsha» в выпадающем списке.
String tableFieldLabel(AppLocalizations l, TableField f) => switch (f) {
  TableField.date => l.csvDate,
  TableField.time => l.csvTime,
  TableField.amount => l.csvAmount,
  TableField.type => l.csvType,
  TableField.category => l.csvCategory,
  TableField.account => l.csvAccount,
  TableField.transferAccount => l.csvTransferAccount,
  TableField.note => l.csvNote,
  TableField.merchant => l.csvMerchant,
  TableField.skip => l.csvSkipField,
};

/// Чип узнанного файла: «Aqsha», «Monefy», «CSV» или «Excel».
String tablePresetLabel(
  AppLocalizations l,
  TablePreset p, {
  TableFileFormat format = TableFileFormat.csv,
}) => switch (p) {
  TablePreset.aqsha => 'Aqsha',
  TablePreset.monefy => 'Monefy',
  TablePreset.generic =>
    format == TableFileFormat.xlsx ? 'Excel' : l.csvPresetGeneric,
};

/// «без даты: 1, уже есть в Aqsha: 3»; пропусков нет — `null`.
String? tableSkippedText(
  AppLocalizations l,
  Map<TableSkipReason, int> skipped,
) {
  if (skipped.isEmpty) return null;
  return <String>[
    for (final TableSkipReason r in TableSkipReason.values)
      if ((skipped[r] ?? 0) > 0)
        switch (r) {
          TableSkipReason.noDate => l.csvImpSkipNoDate(skipped[r]!),
          TableSkipReason.noAmount => l.csvImpSkipNoAmount(skipped[r]!),
          TableSkipReason.noTransferAccount => l.csvImpSkipNoTransfer(
            skipped[r]!,
          ),
          TableSkipReason.duplicate => l.csvImpSkipDuplicate(skipped[r]!),
        },
  ].join(', ');
}

/// Пункт списка периодов: «Этот год», «Прошлый год», «Всё время»,
/// «Свой период».
String tablePeriodOption(AppLocalizations l, TableExportPeriod p) =>
    switch (p) {
      TableExportPeriod.thisYear => l.dataPeriodThisYear,
      TableExportPeriod.lastYear => l.dataPeriodLastYear,
      TableExportPeriod.allTime => l.dataPeriodAll,
      TableExportPeriod.custom => l.dataPeriodCustom,
    };

/// Чип периода: «2026 год», «Всё время», «1–31 марта».
String tablePeriodChip(
  AppLocalizations l,
  TableExportState s, {
  required DateTime today,
  required String lang,
}) => switch (s.period) {
  TableExportPeriod.thisYear => l.dataPeriodYear(today.year),
  TableExportPeriod.lastYear => l.dataPeriodYear(today.year - 1),
  TableExportPeriod.allTime => l.dataPeriodAll,
  TableExportPeriod.custom => dayRangeText(
    s.customStart ?? today,
    s.customEnd ?? today,
    lang,
    today: today,
  ),
};
