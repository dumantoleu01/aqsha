import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/import/data/kaspi_statement_parser.dart';
import 'package:aqsha/features/import/domain/parsed_entry.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('KaspiStatementParser', () {
    final KaspiStatementParser parser = KaspiStatementParser();

    test('распознаёт операции из реального многострочного формата Kaspi', () {
      // Формат Kaspi: дата / сумма / тип операции / детали — по строкам.
      const String text = '''
ҮЗІНДІ КӨШІРМЕ
Күні
Сомасы
Операция
    Толығырақ
29.06.26
- 4 000,00 ₸
Аударым
    Омиргуль М.
29.06.26
+ 5 000,00 ₸
Толықтыру
    С карты другого банка
28.06.26
- 9 676,00 ₸
Зат сатып алу
    ИП ШАЛКАРОВ Ж
29.05.26ж. қолжетімді:
+ 244,69 ₸
''';
      final List<ParsedEntry> entries = parser.parse(text);
      // строка баланса «29.05.26ж. қолжетімді:» не должна попасть → ровно 3
      expect(entries, hasLength(3));
      expect(entries[0].type, EntryType.expense);
      expect(entries[0].amountMinor, 400000);
      expect(entries[0].description, 'Омиргуль М.');
      expect(entries[1].type, EntryType.income);
      expect(entries[1].amountMinor, 500000);
      expect(entries[1].description, 'С карты другого банка');
      expect(entries[2].amountMinor, 967600);
      expect(entries[2].description, 'ИП ШАЛКАРОВ Ж');
    });

    String row(ParsedEntry e) =>
        '${e.date.toIso8601String().substring(0, 10)} ${e.type.name} '
        '${e.amountMinor} ${e.description}';

    test('дата, сумма, операция и детали в одной строке (ru, en, kk)', () {
      // Раскладка из тестов ZenPlugins: так текст отдаёт pdf.js.
      const String text = '''
Доступно на 04.10.220,00 ₸    Остаток зарплатных денег0,00 ₸
  Пополнения+ 834 370,79 ₸    Другие пополнения300 000,00 ₸
17.04.23ж. қолжетімді:80 995,97 ₸
ДатаСуммаОперация       Детали
30.03.23- 4 093,24 ₸   Покупка      ZOOM.US 888-799-9666
(-8.99 USD)
09.04.23- 20 000,00 ₸   Transfers      Ilsiiar G.
26.02.23- 1 697,53 ₸   Зат сатып алу      Orange Egypt
15.05.23+ 4 500,00 ₸ Пополнение Əсем О.
15.05.23- 8 000,00 ₸ Снятие Банкомат VN Zhibek Zholy 125 BekMart
19.03.26 - 13 950,00 ₸    Покупка       Тест Т.
''';
      expect(parser.parse(text).map(row), <String>[
        '2023-03-30 expense 409324 ZOOM.US 888-799-9666',
        '2023-04-09 expense 2000000 Ilsiiar G.',
        '2023-02-26 expense 169753 Orange Egypt',
        '2023-05-15 income 450000 Əсем О.',
        '2023-05-15 expense 800000 Банкомат VN Zhibek Zholy 125 BekMart',
        '2026-03-19 expense 1395000 Тест Т.',
      ]);
    });

    test('выписка депозита: остаток после операции — не детали', () {
      const String text = '''
Дата открытия:
  06.02.2023
  На Депозите 01.05.23
297 652,23 ₸
ДатаСуммаОперацияДеталиНа Депозите
01.05.23+1 258,66 ₸Вознаграждение298 910,89 ₸
01.05.23-2 000,00 ₸Перевод296 910,89 ₸
''';
      expect(parser.parse(text).map(row), <String>[
        '2023-05-01 income 125866 Вознаграждение',
        '2023-05-01 expense 200000 Перевод',
      ]);
    });

    test('текст без дат/сумм игнорируется', () {
      final List<ParsedEntry> entries =
          parser.parse('Просто текст\nОстаток: 1000 ₸');
      expect(entries, isEmpty);
    });

    test('importHash стабилен и различает операции', () {
      final ParsedEntry a = ParsedEntry(
          date: DateTime(2026, 6, 26),
          amountMinor: 350000,
          type: EntryType.expense,
          description: 'Magnum');
      final ParsedEntry b = ParsedEntry(
          date: DateTime(2026, 6, 26),
          amountMinor: 350000,
          type: EntryType.expense,
          description: 'Magnum');
      final ParsedEntry c = ParsedEntry(
          date: DateTime(2026, 6, 26),
          amountMinor: 350001,
          type: EntryType.expense,
          description: 'Magnum');
      expect(a.importHash, b.importHash);
      expect(a.importHash, isNot(c.importHash));
    });
  });

  test('findExistingHashes находит уже импортированные', () async {
    final AppDatabase db = AppDatabase.forTesting(NativeDatabase.memory());
    final TransactionsRepositoryImpl repo = TransactionsRepositoryImpl(db);
    final int accId = await db.into(db.accounts).insert(
          AccountsCompanion.insert(name: 'X', type: AccountType.cash),
        );
    await repo.createTransaction(
      accountId: accId,
      amountMinor: 1000,
      type: EntryType.expense,
      date: DateTime(2026, 6, 26),
      importHash: 'h1',
    );

    final Set<String> res =
        await repo.findExistingHashes(<String>['h1', 'h2']);
    expect(res, <String>{'h1'});
    await db.close();
  });
}
