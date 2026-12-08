import 'dart:convert';
import 'dart:io';

import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/capture/data/freedom_push_parser.dart';
import 'package:aqsha/features/capture/data/halyk_push_parser.dart';
import 'package:aqsha/features/capture/data/kaspi_push_parser.dart';
import 'package:aqsha/features/capture/domain/bank_push_parser.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final Map<String, dynamic> fixtures =
      jsonDecode(File('test/fixtures/bank_pushes.json').readAsStringSync())
          as Map<String, dynamic>;
  final DateTime ts = DateTime(2026, 12, 3, 14, 32);

  void checkFixtures(String bank, BankPushParser parser) {
    for (final dynamic raw in fixtures[bank] as List<dynamic>) {
      final Map<String, dynamic> push = raw as Map<String, dynamic>;
      final Map<String, dynamic>? expected =
          push['expected'] as Map<String, dynamic>?;
      test('$bank: «${push['body']}»', () {
        expect(parser.supports(push['app'] as String), isTrue);
        final ParsedEntry? e = parser.parse(
          title: push['title'] as String,
          content: push['body'] as String,
          timestamp: ts,
        );
        if (expected == null) {
          expect(e, isNull);
          return;
        }
        expect(e, isNotNull);
        expect(e!.amountMinor, expected['amountMinor']);
        expect(e.type.name, expected['type']);
        expect(e.date, ts);
      });
    }
  }

  group(
    'KaspiPushParser на фикстурах',
    () => checkFixtures('kaspi', KaspiPushParser()),
  );
  group(
    'FreedomPushParser на фикстурах',
    () => checkFixtures('freedom', FreedomPushParser()),
  );
  group(
    'HalykPushParser на фикстурах',
    () => checkFixtures('halyk', HalykPushParser()),
  );

  test('supports различает банки', () {
    final BankPushParser kaspi = KaspiPushParser();
    final BankPushParser freedom = FreedomPushParser();
    final BankPushParser halyk = HalykPushParser();
    expect(kaspi.supports('Freedom Bank'), isFalse);
    expect(kaspi.supports('kz.kkb.homebank'), isFalse);
    expect(freedom.supports('kz.kaspi.mobile'), isFalse);
    expect(freedom.supports('FREEDOM'), isTrue);
    expect(freedom.supports('ffinbank.MyFreedom'), isTrue);
    expect(halyk.supports('kz.kkb.homebank'), isTrue);
    expect(halyk.supports('Halyk'), isTrue);
    expect(halyk.supports('Homebank'), isTrue);
    expect(halyk.supports('kz.kaspi.mobile'), isFalse);
  });

  test('описание по умолчанию — имя банка, если текст пуша пуст', () {
    final ParsedEntry? e = FreedomPushParser().parse(
      title: 'Покупка 100 ₸',
      content: '',
      timestamp: ts,
    );
    expect(e!.type, EntryType.expense);
    expect(e.description, 'Покупка 100 ₸');
  });
}
