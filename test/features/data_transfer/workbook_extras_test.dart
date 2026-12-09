import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/xlsx/xlsx_book.dart';
import 'package:aqsha/features/data_transfer/domain/table_export_period.dart';
import 'package:aqsha/features/data_transfer/domain/table_import_store.dart';
import 'package:aqsha/features/data_transfer/domain/workbook_extras.dart';
import 'package:aqsha/features/data_transfer/domain/workbook_extras_reader.dart';
import 'package:aqsha/features/data_transfer/domain/workbook_meta.dart';
import 'package:aqsha/features/data_transfer/presentation/workbook_label_texts.dart';
import 'package:flutter_test/flutter_test.dart';

const WorkbookMeta meta = WorkbookMeta(
  version: 1,
  languageCode: 'kk',
  period: TableExportPeriod.allTime,
);

void main() {
  test('колонки переставили в Excel — читаются по шапке', () {
    final WorkbookExtras extras = readWorkbookExtras(
      const XlsxBook(<XlsxSheet>[
        XlsxSheet(
          name: 'Шоттар',
          rows: <List<XlsxCell?>>[
            <XlsxCell?>[
              XlsxText('Мұрағатта'),
              XlsxText('Бастапқы қалдық'),
              XlsxText('Атауы'),
              XlsxText('Түрі'),
            ],
            <XlsxCell?>[
              XlsxText('иә'),
              XlsxNumber(1200.5),
              XlsxText('Halyk'),
              XlsxText('Жинақ'),
            ],
            <XlsxCell?>[null, null, null, XlsxText('Карта')],
          ],
        ),
      ]),
      meta,
      workbookLabelsFor('kk'),
      knownIcons: const <int>{},
    );
    final PlannedAccount halyk = extras.accounts.single;
    expect(halyk.name, 'Halyk');
    expect(halyk.tempId, -1);
    expect(halyk.type, AccountType.savings);
    expect(halyk.initialBalanceMinor, 120050);
    expect(halyk.archived, isTrue);
    expect(halyk.currency, 'KZT');
  });

  test('последние 4 цифры: текстом, числом без нуля, старая книга без '
      'колонки', () {
    WorkbookExtras read(List<List<XlsxCell?>> rows) => readWorkbookExtras(
      XlsxBook(<XlsxSheet>[XlsxSheet(name: 'Шоттар', rows: rows)]),
      meta,
      workbookLabelsFor('kk'),
      knownIcons: const <int>{},
    );
    final WorkbookExtras book = read(<List<XlsxCell?>>[
      <XlsxCell?>[XlsxText('Атауы'), XlsxText('Соңғы 4 сан')],
      <XlsxCell?>[XlsxText('Freedom'), XlsxText('0707')],
      // Excel превратил «0707» в число.
      <XlsxCell?>[XlsxText('Freedom 2'), XlsxNumber(707)],
      <XlsxCell?>[XlsxText('Halyk'), XlsxText('12345')],
      <XlsxCell?>[XlsxText('Наличные'), null],
    ]);
    expect(
      book.accounts.map((PlannedAccount a) => a.lastDigits),
      <String?>['0707', '0707', null, null],
    );
    final WorkbookExtras old = read(<List<XlsxCell?>>[
      <XlsxCell?>[XlsxText('Атауы'), XlsxText('Түрі')],
      <XlsxCell?>[XlsxText('Kaspi'), XlsxText('Карта')],
    ]);
    expect(old.accounts.single.lastDigits, isNull);
  });

  test('категории: чужой значок и цвет-не-цвет — по умолчанию', () {
    final WorkbookExtras extras = readWorkbookExtras(
      const XlsxBook(<XlsxSheet>[
        XlsxSheet(
          name: 'Санаттар',
          rows: <List<XlsxCell?>>[
            <XlsxCell?>[
              XlsxText('Атауы (kk)'),
              XlsxText('Атауы (ru)'),
              XlsxText('Түрі'),
              XlsxText('Белгіше (коды)'),
              XlsxText('Түсі'),
            ],
            <XlsxCell?>[
              XlsxText('Гүлдер'),
              null,
              XlsxText('Шығыс'),
              XlsxNumber(99999),
              XlsxText('розовый'),
            ],
            <XlsxCell?>[
              XlsxText('Сыйақы'),
              XlsxText('Кешбэк'),
              XlsxText('Кіріс'),
              XlsxNumber(57813),
              XlsxText('#e91e63'),
            ],
            <XlsxCell?>[XlsxText('Аударым'), null, XlsxText('Аударым')],
          ],
        ),
      ]),
      meta,
      workbookLabelsFor('kk'),
      knownIcons: const <int>{57813},
    );
    expect(extras.categories, hasLength(2));
    final PlannedCategory flowers = extras.categories.first;
    expect(flowers.nameRu, 'Гүлдер', reason: 'нет ru — берём kk');
    expect(flowers.iconCodePoint, isNull);
    expect(flowers.colorValue, isNull);
    final PlannedCategory cashback = extras.categories.last;
    expect(cashback.type, EntryType.income);
    expect(cashback.iconCodePoint, 57813);
    expect(cashback.colorValue, 0xFFE91E63);
  });

  test('чужая книга без служебного листа — не своя', () {
    expect(
      readOwnWorkbook(
        const XlsxBook(<XlsxSheet>[
          XlsxSheet(name: 'Лист1', rows: <List<XlsxCell?>>[]),
        ]),
        workbookLabelsFor,
        knownIcons: const <int>{},
      ),
      isNull,
    );
    expect(parseCategoryColor('4CAF50'), 0xFF4CAF50);
    expect(parseCategoryColor('#12345'), isNull);
  });
}
