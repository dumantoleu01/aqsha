import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/import/data/bank_statement_parser.dart';
import 'package:aqsha/features/import/data/statement_text_extractor.dart';
import 'package:aqsha/features/import/domain/transfer_words.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

void main() {
  final BankStatementParser parser = BankStatementParser();

  test('выписка Halyk → разбор Halyk', () {
    final String text = File(
      'test/fixtures/statements/halyk_zenmoney.txt',
    ).readAsStringSync();
    final List<ParsedEntry> entries = parser.parse(text).entries;
    expect(entries, hasLength(10));
    expect(entries.first.description, 'DIONA SHOP');
  });

  test('остальное — разбор Kaspi, как раньше', () {
    const String kaspi = '29.06.26\n- 4 000,00 ₸\nАударым\n    Омиргуль М.\n';
    final List<ParsedEntry> entries = parser.parse(kaspi).entries;
    expect(entries, hasLength(1));
    expect(entries.single.amountMinor, 400000);
    expect(entries.single.description, 'Омиргуль М.');
  });

  test('PDF-таблица Halyk через наш извлекатель текста', () {
    final Uint8List pdf = _halykLikePdf();
    final String text = StatementTextExtractor().extractFromPdf(pdf);
    final List<String> rows = parser
        .parse(text)
        .entries
        .map(
          (ParsedEntry e) => '${e.type.name} ${e.amountMinor} ${e.description}',
        )
        .toList();
    expect(rows, <String>[
      'expense 512900 DIONA SHOP',
      'income 30442600 Поступление перевода',
    ]);
  });

  group('переводы между своими счетами', () {
    ParsedEntry entry(String description) => ParsedEntry(
      date: DateTime(2024, 8, 14),
      amountMinor: 100,
      type: EntryType.expense,
      description: description,
    );

    test('депозит и «между своими» — свои счета', () {
      expect(isOwnTransfer(entry('Перевод на депозит')), isTrue);
      expect(isOwnTransfer(entry('Зачисление с депозита')), isTrue);
      expect(isOwnTransfer(entry('Перевод Между своими счетами')), isTrue);
    });

    test('покупки и переводы людям — нет', () {
      expect(isOwnTransfer(entry('DIONA SHOP')), isFalse);
      expect(isOwnTransfer(entry('Перевод на другую карту')), isFalse);
    });

    test('«похоже на перевод»: свои и переводы с карты на карту', () {
      for (final String d in <String>[
        'Между своими счетами',
        'Перевод с карты на карту',
        'С карты другого банка',
        'Пополнение с карты',
        'Картадан картаға аударым',
        'Card to card transfer',
      ]) {
        expect(looksLikeTransfer(entry(d)), isTrue, reason: d);
      }
    });

    test('«похоже на перевод»: покупки, люди, проценты — нет', () {
      for (final String d in <String>[
        'DIONA SHOP',
        'Айгерім Б.',
        'Пополнение',
        'Зачислить',
      ]) {
        expect(looksLikeTransfer(entry(d)), isFalse, reason: d);
      }
    });
  });
}

/// PDF с таблицей в раскладке Halyk: шапка банка и две строки операций.
Uint8List _halykLikePdf() {
  final PdfDocument doc = PdfDocument();
  final PdfPage page = doc.pages.add();
  final PdfTrueTypeFont cyr = PdfTrueTypeFont(
    File('assets/fonts/Inter-Regular.ttf').readAsBytesSync(),
    7,
  );
  page.graphics.drawString(
    'АО "Народный Банк Казахстана" БИК: HSBKKZKX\nВалюта счета: KZT',
    cyr,
    bounds: const Rect.fromLTWH(0, 0, 500, 30),
  );
  final PdfGrid grid = PdfGrid()..columns.add(count: 9);
  grid.style.font = cyr;
  for (final List<String> r in <List<String>>[
    <String>[
      '16.07.2024',
      '16.07.2024',
      'Операция оплаты у коммерсанта DIONA SHOP',
      '- 5 129,00',
      'KZT',
      '0,00',
      '- 5 129,00',
      '0,00',
      '440563******1111',
    ],
    <String>[
      '14.08.2024',
      '15.08.2024',
      'Поступление перевода',
      '304 426,00',
      'KZT',
      '304 426,00',
      '0,00',
      '0,00',
      '440563******1111',
    ],
  ]) {
    final PdfGridRow row = grid.rows.add();
    for (int i = 0; i < r.length; i++) {
      row.cells[i].value = r[i];
    }
  }
  grid.draw(page: page, bounds: const Rect.fromLTWH(0, 40, 500, 0));
  final Uint8List bytes = Uint8List.fromList(doc.saveSync());
  doc.dispose();
  return bytes;
}
