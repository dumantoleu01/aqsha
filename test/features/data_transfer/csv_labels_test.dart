import 'package:aqsha/features/data_transfer/presentation/csv_labels.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'csv_test_labels.dart';

void main() {
  test('подписи экспорта из ARB — те же, что в тестах домена', () {
    for (final (String code, List<String> headers) in <(String, List<String>)>[
      ('ru', csvLabelsRu.headerRow),
      ('kk', csvLabelsKk.headerRow),
    ]) {
      final AppLocalizations l = lookupAppLocalizations(Locale(code));
      expect(csvExportLabels(l, code).headerRow, headers, reason: code);
    }
    final AppLocalizations ru = lookupAppLocalizations(const Locale('ru'));
    expect(csvExportLabels(ru, 'ru').types, csvLabelsRu.types);
    expect(csvExportLabels(ru, 'ru').sources, csvLabelsRu.sources);
  });

  test('свой экспорт узнаётся на обоих языках', () {
    expect(aqshaCsvHeaderSets(), <List<String>>[
      csvLabelsRu.headerRow,
      csvLabelsKk.headerRow,
    ]);
  });
}
