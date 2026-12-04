import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/reports/domain/period_range.dart';
import 'package:aqsha/features/reports/domain/period_series.dart';
import 'package:aqsha/features/transactions/domain/transaction_list_item.dart';
import 'package:flutter_test/flutter_test.dart';

import 'report_entries.dart';

void main() {
  final DateTime today = DateTime(2026, 12, 17, 14, 32);
  final PeriodRange dec = PeriodRange.of(PeriodType.month, today);

  /// Траты как в макете: июль … ноябрь и 1–17 декабря.
  final List<TransactionListItem> months = <TransactionListItem>[
    for (final (int month, int tenge) in <(int, int)>[
      (6, 999999),
      (7, 276100),
      (8, 334800),
      (9, 259600),
      (10, 247300),
      (11, 268000),
      (12, 186400),
    ])
      spend(tenge, DateTime(2026, month, 10)),
    transfer(500000, DateTime(2026, 12, 3)),
    earn(450000, DateTime(2026, 12, 1)),
  ];

  test('шесть месяцев по выбранный, суммы без переводов и доходов', () {
    final PeriodSeries s = PeriodSeries.of(
      months,
      kind: EntryType.expense,
      selected: dec,
      today: today,
    );
    expect(
      s.points.map((PeriodTotal p) => (p.range.start.month, p.totalMinor)),
      <(int, int)>[
        (7, 27610000),
        (8, 33480000),
        (9, 25960000),
        (10, 24730000),
        (11, 26800000),
        (12, 18640000),
      ],
    );
    expect(s.selected.range, dec);
  });

  test('среднее — по завершённым периодам, текущий не в счёт', () {
    final PeriodSeries s = PeriodSeries.of(
      months,
      kind: EntryType.expense,
      selected: dec,
      today: today,
    );
    // (276 100 + 334 800 + 259 600 + 247 300 + 268 000) / 5 = 277 160 ₸.
    expect(s.averageMinor, 27716000);
  });

  test('прогноз текущего периода по темпу: 186 400 ₸ за 17 из 31 дня', () {
    final PeriodSeries s = PeriodSeries.of(
      months,
      kind: EntryType.expense,
      selected: dec,
      today: today,
    );
    expect(s.forecastMinor, 33990588); // 18 640 000 × 31 / 17, вниз
    expect(s.maxMinor, 33990588);
  });

  test('прошедший период: среднее по всем шести, прогноза нет', () {
    final PeriodSeries s = PeriodSeries.of(
      months,
      kind: EntryType.expense,
      selected: dec.previous,
      today: today,
    );
    expect(s.points.first.range.start, DateTime(2026, 6));
    expect(s.forecastMinor, isNull);
    // (999 999 + 276 100 + 334 800 + 259 600 + 247 300 + 268 000) / 6.
    expect(s.averageMinor, 39763317);
    expect(s.maxMinor, 99999900);
  });

  test('недели — с понедельника, через границу года', () {
    final PeriodSeries s = PeriodSeries.of(
      <TransactionListItem>[spend(100, DateTime(2026, 12, 28))],
      kind: EntryType.expense,
      selected: PeriodRange.of(PeriodType.week, DateTime(2027, 1, 2)),
      today: DateTime(2027, 1, 2),
      count: 3,
    );
    expect(s.points.map((PeriodTotal p) => p.range.start), <DateTime>[
      DateTime(2026, 12, 14),
      DateTime(2026, 12, 21),
      DateTime(2026, 12, 28),
    ]);
    expect(s.points.last.totalMinor, 10000);
  });

  test('пусто или только переводы — нули, без прогноза', () {
    final PeriodSeries s = PeriodSeries.of(
      <TransactionListItem>[transfer(5000, DateTime(2026, 12, 3))],
      kind: EntryType.expense,
      selected: dec,
      today: today,
    );
    expect(s.points.every((PeriodTotal p) => p.totalMinor == 0), isTrue);
    expect(s.averageMinor, 0);
    expect(s.forecastMinor, isNull);
    expect(s.maxMinor, 0);
  });

  test('доходы — своим рядом', () {
    final PeriodSeries s = PeriodSeries.of(
      months,
      kind: EntryType.income,
      selected: dec,
      today: today,
    );
    expect(s.selected.totalMinor, 45000000);
  });

  test('рано для прогноза: прошло меньше четверти периода — его нет', () {
    final List<TransactionListItem> rent = <TransactionListItem>[
      spend(120000, DateTime(2026, 12, 1)),
      spend(34680, DateTime(2026, 12, 3)),
    ];
    PeriodSeries on(int day) => PeriodSeries.of(
      rent,
      kind: EntryType.expense,
      selected: dec,
      today: DateTime(2026, 12, day, 20),
    );
    // 4 декабря: 154 680 × 31 / 4 ≈ 1,2 млн — темп ещё ни о чём.
    expect(on(4).forecastMinor, isNull);
    expect(on(7).forecastMinor, isNull);
    // С 8-го (31 / 4 = 7,75 дня прошло) — по темпу.
    expect(on(8).forecastMinor, 15468000 * 31 ~/ 8);
  });
}
