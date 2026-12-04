import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/dashboard/domain/category_spending.dart';
import 'package:aqsha/features/reports/domain/category_breakdown.dart';
import 'package:aqsha/features/reports/domain/period_range.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'report_entries.dart';

void main() {
  final PeriodRange dec = PeriodRange.of(PeriodType.month, DateTime(2026, 12));
  final DateTime d = DateTime(2026, 12, 5, 12);

  CategoryBreakdown of(
    List<TransactionListItem> items, {
    EntryType kind = EntryType.expense,
  }) => CategoryBreakdown.of(items, kind: kind, range: dec);

  test('суммы по категориям за период, крупные сверху', () {
    final CategoryBreakdown b = of(<TransactionListItem>[
      spend(3000, d, category: 1),
      spend(64200, d, category: 2),
      spend(1000, d, category: 1),
      spend(999, DateTime(2026, 11, 30, 23), category: 3), // прошлый месяц
      spend(999, DateTime(2027), category: 3), // следующий
    ]);
    expect(
      b.categories.map((CategorySpending c) => (c.categoryId, c.totalMinor)),
      <(int?, int)>[(2, 6420000), (1, 400000)],
    );
    expect(b.totalMinor, 6820000);
    expect(b.categories.first.nameRu, 'Категория 2');
  });

  test('доходы — отдельно от расходов, переводы не входят никуда', () {
    final List<TransactionListItem> items = <TransactionListItem>[
      spend(500, d, category: 1),
      earn(450000, d, category: 9),
      transfer(20000, d, category: 1),
    ];
    expect(of(items).totalMinor, 50000);
    expect(of(items, kind: EntryType.income).totalMinor, 45000000);
    expect(of(items, kind: EntryType.income).categories.single.categoryId, 9);
  });

  test('только переводы — пусто и ноль', () {
    final CategoryBreakdown b = of(<TransactionListItem>[
      transfer(20000, d, category: 1),
    ]);
    expect(b.categories, isEmpty);
    expect(b.totalMinor, 0);
    expect(b.slices(4), isEmpty);
    expect(b.percentOf(0), 0);
  });

  test('записи без категории — одной строкой', () {
    final CategoryBreakdown b = of(<TransactionListItem>[
      spend(100, d),
      spend(200, d),
    ]);
    expect(b.categories.single.categoryId, isNull);
    expect(b.categories.single.totalMinor, 30000);
  });

  test('пончик: топ-4 и «Другое» из остальных', () {
    final CategoryBreakdown b = of(<TransactionListItem>[
      for (final (int cat, int tenge) in <(int, int)>[
        (1, 64200),
        (2, 45000),
        (3, 28900),
        (4, 21500),
        (5, 14000),
        (6, 7300),
        (7, 3990),
        (8, 1510),
      ])
        spend(tenge, d, category: cat),
    ]);
    final List<BreakdownSlice> slices = b.slices(4);
    expect(
      slices.map((BreakdownSlice s) => (s.category?.categoryId, s.minor)),
      <(int?, int)>[
        (1, 6420000),
        (2, 4500000),
        (3, 2890000),
        (4, 2150000),
        (null, 2680000),
      ],
    );
    expect(slices.last.isOther, isTrue);
    // Проценты от всех трат 186 400 ₸, половина — вверх.
    expect(slices.map((BreakdownSlice s) => b.percentOf(s.minor)), <int>[
      34,
      24,
      16,
      12,
      14,
    ]);
  });

  test('«Другое» из одной категории не делается — она сама', () {
    final CategoryBreakdown b = of(<TransactionListItem>[
      for (int cat = 1; cat <= 5; cat++) spend(100 * cat, d, category: cat),
    ]);
    expect(b.slices(4), hasLength(5));
    expect(b.slices(4).any((BreakdownSlice s) => s.isOther), isFalse);
  });
}
