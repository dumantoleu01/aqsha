import 'package:aqsha/features/data_transfer/domain/import_table.dart';
import 'package:aqsha/features/data_transfer/domain/table_columns.dart';
import 'package:aqsha/features/data_transfer/domain/xlsx_import_table.dart';
import 'package:aqsha/features/data_transfer/presentation/table_labels.dart';
import 'package:aqsha/features/data_transfer/presentation/workbook_label_texts.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'table_test_labels.dart';

void main() {
  test('подписи экспорта из ARB — те же, что в тестах домена', () {
    for (final (String code, List<String> headers) in <(String, List<String>)>[
      ('ru', tableLabelsRu.headerRow),
      ('kk', tableLabelsKk.headerRow),
    ]) {
      final AppLocalizations l = lookupAppLocalizations(Locale(code));
      expect(tableExportLabels(l, code).headerRow, headers, reason: code);
    }
    final AppLocalizations ru = lookupAppLocalizations(const Locale('ru'));
    expect(tableExportLabels(ru, 'ru').types, tableLabelsRu.types);
    expect(tableExportLabels(ru, 'ru').sources, tableLabelsRu.sources);
  });

  test('свой экспорт узнаётся на обоих языках', () {
    expect(aqshaHeaderSets(), <List<String>>[
      tableLabelsRu.headerRow,
      tableLabelsKk.headerRow,
    ]);
  });

  test('чип файла: чужой Excel — «Excel», чужой CSV — «CSV»', () {
    final AppLocalizations ru = lookupAppLocalizations(const Locale('ru'));
    expect(tablePresetLabel(ru, TablePreset.generic), 'CSV');
    expect(
      tablePresetLabel(ru, TablePreset.generic, format: TableFileFormat.xlsx),
      'Excel',
    );
    expect(
      tablePresetLabel(ru, TablePreset.aqsha, format: TableFileFormat.xlsx),
      'Aqsha',
    );
  });

  test('листы операций — на обоих языках, с типом и старым «Операции»', () {
    final List<OperationSheet> sheets = operationSheetsOf();
    expect(sheets.map((OperationSheet s) => s.name), <String>[
      'Расходы',
      'Доходы',
      'Переводы',
      'Операции',
      'Шығыстар',
      'Кірістер',
      'Аударымдар',
      'Операциялар',
    ]);
    expect(sheets.first.typeLabel, 'Расход');
    expect(sheets.first.typeHeader, 'Тип');
    expect(sheets[3].typeLabel, isNull);
  });
}
