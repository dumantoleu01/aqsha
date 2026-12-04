import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/reports/domain/period_comparison.dart';
import 'package:aqsha/features/reports/domain/period_range.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'report_entries.dart';

void main() {
  PeriodComparison compare(
    List<TransactionListItem> items, {
    required PeriodRange selected,
    required DateTime today,
    EntryType kind = EntryType.expense,
  }) =>
      PeriodComparison.of(items, kind: kind, selected: selected, today: today);

  group('идущий месяц — те же дни прошлого', () {
    final DateTime today = DateTime(2026, 12, 17, 14);
    final PeriodRange dec = PeriodRange.of(PeriodType.month, today);
    final List<TransactionListItem> items = <TransactionListItem>[
      spend(186400, DateTime(2026, 12, 10)),
      spend(158000, DateTime(2026, 11, 17, 23, 59)), // 17-е — в счёт
      spend(110000, DateTime(2026, 11, 18)), // после 17-го — нет
    ];

    test('1–17 декабря против 1–17 ноября: на 18% больше', () {
      final PeriodComparison c = compare(items, selected: dec, today: today);
      expect(c.current.start, DateTime(2026, 12));
      expect(c.current.end, DateTime(2026, 12, 18));
      expect(c.previous.start, DateTime(2026, 11));
      expect(c.previous.end, DateTime(2026, 11, 18));
      expect(c.currentMinor, 18640000);
      expect(c.previousMinor, 15800000);
      expect(c.deltaMinor, 2840000);
      expect(c.percent, 18);
      expect(c.trend, ComparisonTrend.more);
    });
  });

  test('31 марта: прошлый месяц короче — весь февраль', () {
    final DateTime today = DateTime(2026, 3, 31, 9);
    final PeriodComparison c = compare(
      <TransactionListItem>[
        spend(100, DateTime(2026, 3, 31)),
        spend(400, DateTime(2026, 2, 28, 20)),
      ],
      selected: PeriodRange.of(PeriodType.month, today),
      today: today,
    );
    expect(c.previous.end, DateTime(2026, 3));
    expect(c.previousMinor, 40000);
    expect(c.percent, 75);
    expect(c.trend, ComparisonTrend.less);
  });

  test('29 февраля високосного: 1–29 января', () {
    final DateTime today = DateTime(2028, 2, 29);
    final PeriodComparison c = compare(
      <TransactionListItem>[
        spend(100, DateTime(2028, 1, 29)),
        spend(100, DateTime(2028, 1, 30)),
      ],
      selected: PeriodRange.of(PeriodType.month, today),
      today: today,
    );
    expect(c.current.end, DateTime(2028, 3));
    expect(c.previous.end, DateTime(2028, 1, 30));
    expect(c.previousMinor, 10000);
  });

  test('прошедший месяц — целиком против целого предыдущего', () {
    final PeriodComparison c = compare(
      <TransactionListItem>[spend(100, DateTime(2026, 10, 31))],
      selected: PeriodRange.of(PeriodType.month, DateTime(2026, 11)),
      today: DateTime(2026, 12, 17),
    );
    expect(c.current.end, DateTime(2026, 12));
    // В ноябре 30 дней — с октября берутся те же 30.
    expect(c.previous.end, DateTime(2026, 10, 31));
    expect(c.previousMinor, 0);
  });

  test('неделя: понедельник–пятница против прошлых понедельника–пятницы', () {
    final DateTime friday = DateTime(2026, 12, 4, 18);
    final PeriodComparison c = compare(
      <TransactionListItem>[
        spend(100, DateTime(2026, 11, 27)), // прошлая пятница — в счёт
        spend(900, DateTime(2026, 11, 28)), // прошлая суббота — нет
      ],
      selected: PeriodRange.of(PeriodType.week, friday),
      today: friday,
    );
    expect(c.current.start, DateTime(2026, 11, 30));
    expect(c.previous.start, DateTime(2026, 11, 23));
    expect(c.previous.end, DateTime(2026, 11, 28));
    expect(c.previousMinor, 10000);
  });

  test('год через границу: те же 338 дней прошлого года', () {
    final DateTime today = DateTime(2026, 12, 4);
    final PeriodComparison c = compare(
      <TransactionListItem>[],
      selected: PeriodRange.of(PeriodType.year, today),
      today: today,
    );
    expect(c.previous.start, DateTime(2025));
    expect(c.previous.end, DateTime(2025, 12, 5));
  });

  test('в прошлом периоде ноль — процента нет', () {
    final DateTime today = DateTime(2026, 12, 17);
    final PeriodComparison c = compare(
      <TransactionListItem>[spend(100, DateTime(2026, 12, 2))],
      selected: PeriodRange.of(PeriodType.month, today),
      today: today,
    );
    expect(c.percent, isNull);
    expect(c.trend, ComparisonTrend.more);
  });

  test('только переводы — нули, без изменений', () {
    final DateTime today = DateTime(2026, 12, 17);
    final PeriodComparison c = compare(
      <TransactionListItem>[
        transfer(100, DateTime(2026, 12, 2)),
        transfer(500, DateTime(2026, 11, 2)),
      ],
      selected: PeriodRange.of(PeriodType.month, today),
      today: today,
    );
    expect(c.currentMinor, 0);
    expect(c.previousMinor, 0);
    expect(c.percent, isNull);
    expect(c.trend, ComparisonTrend.same);
    expect(c.changes, isEmpty);
  });

  test('что изменилось: категории по размеру разницы, без неизменных', () {
    final DateTime today = DateTime(2026, 12, 17);
    final PeriodComparison c = compare(
      <TransactionListItem>[
        spend(28900, DateTime(2026, 12, 3), category: 1),
        spend(16600, DateTime(2026, 11, 3), category: 1),
        spend(21500, DateTime(2026, 12, 3), category: 2),
        spend(23600, DateTime(2026, 11, 3), category: 2),
        spend(5000, DateTime(2026, 12, 3), category: 3),
        spend(5000, DateTime(2026, 11, 3), category: 3),
        spend(3000, DateTime(2026, 11, 4), category: 4),
      ],
      selected: PeriodRange.of(PeriodType.month, today),
      today: today,
    );
    expect(
      c.changes.map(
        (CategoryChange ch) => (ch.categoryId, ch.deltaMinor, ch.percent),
      ),
      <(int?, int, int?)>[(1, 1230000, 74), (4, -300000, 100), (2, -210000, 9)],
    );
    expect(c.changes.first.nameRu, 'Категория 1');
  });
}
