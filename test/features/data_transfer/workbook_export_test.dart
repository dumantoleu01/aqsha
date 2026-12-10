import 'dart:typed_data';

import 'package:aqsha/core/database/default_categories.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/xlsx/xlsx_book.dart';
import 'package:aqsha/core/xlsx/xlsx_reader.dart';
import 'package:aqsha/core/xlsx/xlsx_writer.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/data_transfer/domain/export_workbook.dart';
import 'package:aqsha/features/data_transfer/domain/table_export_file.dart';
import 'package:aqsha/features/data_transfer/domain/table_export_period.dart';
import 'package:aqsha/features/data_transfer/domain/workbook_meta.dart';
import 'package:aqsha/features/data_transfer/presentation/workbook_label_texts.dart';
import 'package:aqsha/features/payments/data/payments_repository_impl.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:flutter_test/flutter_test.dart';

import 'table_test_env.dart';
import 'table_test_labels.dart';

void main() {
  late TableTestEnv env;

  setUp(() async {
    env = await TableTestEnv.create();
    final int food = await env.category('Продукты');
    await env.transactions.createTransaction(
      accountId: env.gold,
      categoryId: food,
      amountMinor: 250050,
      type: EntryType.expense,
      date: DateTime(2026, 3, 5, 14, 7),
      note: '=1+1',
      merchant: 'Magnum',
    );
    await env.transactions.createTransaction(
      accountId: env.gold,
      amountMinor: 1000000,
      type: EntryType.transfer,
      date: DateTime(2026, 3, 6, 9, 30),
      transferAccountId: env.deposit,
    );
    await env.accounts.archiveAccount(env.cash);
    final BudgetsRepositoryImpl budgets = BudgetsRepositoryImpl(env.db);
    await budgets.saveOverallBudget(limitMinor: 30000000);
    await budgets.createBudget(
      categoryId: food,
      period: BudgetPeriod.month,
      limitMinor: 8000000,
    );
    await PaymentsRepositoryImpl(env.db).createPayment(
      RecurringPayment(
        id: 0,
        name: 'Рассрочка iPhone',
        kind: PaymentKind.installment,
        amountMinor: 4583300,
        accountId: env.gold,
        schedule: const PaymentSchedule.monthly(20),
        startDate: DateTime(2026, 1, 20),
        totalCount: 12,
        paidBeforeCount: 2,
      ),
    );
  });
  tearDown(() => env.db.close());

  Future<(TableExportFile, XlsxBook)> export(TableExportPeriod period) async {
    final ExportWorkbook use = ExportWorkbook(
      env.transactions,
      env.accounts,
      env.categories,
      BudgetsRepositoryImpl(env.db),
      PaymentsRepositoryImpl(env.db),
      encode: (XlsxBook b) async => encodeXlsx(b),
      clock: () => DateTime(2026, 12, 6, 23, 10),
    );
    final TableExportFile file = await use(
      tableExportRange(period, today: DateTime(2026, 12, 6)),
      workbookLabelsFor('ru'),
    );
    return (file, decodeXlsx(Uint8List.fromList(file.bytes)));
  }

  test(
    'расходы, доходы, переводы и ещё четыре листа + скрытый служебный',
    () async {
      final (TableExportFile file, XlsxBook book) = await export(
        TableExportPeriod.thisYear,
      );
      expect(file.fileName, 'aqsha_2026.xlsx');
      expect(file.count, 2);
      expect(book.sheets.map((XlsxSheet s) => s.name), <String>[
        'Расходы',
        'Доходы',
        'Переводы',
        'Счета',
        'Категории',
        'Бюджеты',
        'Платежи',
        '_aqsha',
      ]);
      expect(book.sheets.map((XlsxSheet s) => s.hidden), <bool>[
        false, false, false, false, false, false, false, true, //
      ]);
    },
  );

  test('операции по листам: шапка как у CSV, суммы без минуса', () async {
    final (_, XlsxBook book) = await export(TableExportPeriod.thisYear);
    final List<List<XlsxCell?>> rows = book.sheet('Расходы')!.rows;
    expect(rows, hasLength(2));
    expect(rows.first, <XlsxCell?>[
      for (final String h in tableLabelsRu.headerRow) XlsxText(h),
    ]);
    expect(rows[1], <XlsxCell?>[
      XlsxDate(DateTime(2026, 3, 5)),
      const XlsxTime(14, 7),
      const XlsxText('Расход'),
      const XlsxNumber(2500.5),
      const XlsxText('KZT'),
      const XlsxText('Kaspi Gold'),
      null,
      const XlsxText('Продукты'),
      const XlsxText('=1+1'),
      const XlsxText('Magnum'),
      const XlsxText('Вручную'),
    ]);
    expect(book.sheet('Доходы')!.rows, hasLength(1), reason: 'только шапка');
    final List<XlsxCell?> transfer = book.sheet('Переводы')!.rows[1];
    expect(transfer[2], const XlsxText('Перевод'));
    expect(transfer[3], const XlsxNumber(10000));
    expect(transfer[6], const XlsxText('Депозит'));
    expect(transfer[7], isNull);
  });

  test(
    'счета с архивными, категории на двух языках со значком и цветом',
    () async {
      final (_, XlsxBook book) = await export(TableExportPeriod.thisYear);
      final List<List<XlsxCell?>> accounts = book.sheet('Счета')!.rows;
      expect(accounts.first.first, const XlsxText('Название'));
      expect(accounts.skip(1).map((List<XlsxCell?> r) => r.first), <XlsxCell?>[
        const XlsxText('Kaspi Gold'),
        const XlsxText('Депозит'),
        const XlsxText('Наличные'),
      ]);
      expect(accounts[1], <XlsxCell?>[
        const XlsxText('Kaspi Gold'),
        const XlsxText('Карта'),
        const XlsxText('KZT'),
        const XlsxNumber(0),
        const XlsxNumber(-12500.5),
        const XlsxText('нет'),
      ]);
      expect(accounts.first.last, const XlsxText('Последние 4 цифры'));
      expect(accounts[3].last, const XlsxText('да'));

      final List<List<XlsxCell?>> categories = book.sheet('Категории')!.rows;
      // Шапка и все стартовые категории.
      expect(categories, hasLength(1 + defaultCategories.length));
      final List<XlsxCell?> food = categories[1];
      expect(food.take(3), const <XlsxCell?>[
        XlsxText('Азық-түлік'),
        XlsxText('Продукты'),
        XlsxText('Расход'),
      ]);
      expect(food[3], isA<XlsxNumber>());
      expect(food[4], const XlsxText('#4CAF50'));
    },
  );

  test('бюджеты и платежи — с именами категорий и счетов', () async {
    final (_, XlsxBook book) = await export(TableExportPeriod.thisYear);
    expect(book.sheet('Бюджеты')!.rows.skip(1), <List<XlsxCell?>>[
      const <XlsxCell?>[
        XlsxText('Все расходы'),
        XlsxText('месяц'),
        XlsxNumber(300000),
      ],
      const <XlsxCell?>[
        XlsxText('Продукты'),
        XlsxText('месяц'),
        XlsxNumber(80000),
      ],
    ]);
    final List<XlsxCell?> payment = book.sheet('Платежи')!.rows[1];
    expect(payment, <XlsxCell?>[
      const XlsxText('Рассрочка iPhone'),
      const XlsxText('Рассрочка'),
      const XlsxNumber(45833),
      const XlsxText('Kaspi Gold'),
      null,
      const XlsxText('Каждый месяц'),
      const XlsxNumber(20),
      null,
      XlsxDate(DateTime(2026, 1, 20)),
      const XlsxNumber(12),
      const XlsxNumber(2),
      const XlsxText('Не напоминать'),
      const XlsxText('нет'),
    ]);
  });

  test('служебный лист: период, язык, границы', () async {
    final (_, XlsxBook year) = await export(TableExportPeriod.thisYear);
    final WorkbookMeta meta = readWorkbookMeta(year)!;
    expect(meta.version, workbookFormatVersion);
    expect(meta.languageCode, 'ru');
    expect(meta.period, TableExportPeriod.thisYear);
    expect(meta.isComplete, isFalse);
    expect(meta.from, DateTime(2026));
    expect(meta.to, DateTime(2026, 12, 31));
    expect(meta.exportedAt, DateTime(2026, 12, 6, 23, 10));

    final (TableExportFile file, XlsxBook all) = await export(
      TableExportPeriod.allTime,
    );
    expect(file.fileName, 'aqsha_all.xlsx');
    final WorkbookMeta allMeta = readWorkbookMeta(all)!;
    expect(allMeta.isComplete, isTrue);
    expect(allMeta.from, isNull);
  });
}
