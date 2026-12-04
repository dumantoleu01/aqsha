import 'package:aqsha/features/reports/domain/period_range.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('неделя', () {
    test('с понедельника по воскресенье, время даты не важно', () {
      // 4 декабря 2026 — пятница.
      final PeriodRange w = PeriodRange.of(
        PeriodType.week,
        DateTime(2026, 12, 4, 23, 59),
      );
      expect(w.start, DateTime(2026, 11, 30));
      expect(w.end, DateTime(2026, 12, 7));
      expect(w.last, DateTime(2026, 12, 6));
      expect(w.days, 7);
    });

    test('понедельник и воскресенье — та же неделя', () {
      expect(
        PeriodRange.of(PeriodType.week, DateTime(2026, 11, 30)),
        PeriodRange.of(PeriodType.week, DateTime(2026, 12, 6, 22)),
      );
    });

    test('через границу года', () {
      final PeriodRange w = PeriodRange.of(PeriodType.week, DateTime(2027, 1));
      expect(w.start, DateTime(2026, 12, 28));
      expect(w.next.start, DateTime(2027, 1, 4));
      expect(w.previous.start, DateTime(2026, 12, 21));
    });
  });

  group('месяц', () {
    test('високосный февраль — 29 дней, обычный — 28', () {
      expect(PeriodRange.of(PeriodType.month, DateTime(2028, 2, 10)).days, 29);
      expect(PeriodRange.of(PeriodType.month, DateTime(2026, 2, 10)).days, 28);
    });

    test('соседние месяцы через границу года', () {
      final PeriodRange dec = PeriodRange.of(
        PeriodType.month,
        DateTime(2026, 12, 17),
      );
      expect(dec.next.start, DateTime(2027));
      expect(dec.shift(-12).start, DateTime(2025, 12));
      expect(dec.shift(-12).end, DateTime(2026));
    });
  });

  test('год: с 1 января по 31 декабря, високосный — 366 дней', () {
    final PeriodRange y = PeriodRange.of(PeriodType.year, DateTime(2028, 7));
    expect(y.start, DateTime(2028));
    expect(y.end, DateTime(2029));
    expect(y.days, 366);
    expect(y.previous.days, 365);
  });

  group('свой период', () {
    test('дни включительно, порядок дат не важен', () {
      final PeriodRange r = PeriodRange.custom(
        DateTime(2026, 12, 10, 15),
        DateTime(2026, 11, 25),
      );
      expect(r.type, PeriodType.custom);
      expect(r.start, DateTime(2026, 11, 25));
      expect(r.end, DateTime(2026, 12, 11));
      expect(r.days, 16);
    });

    test('соседний — такой же длины вплотную', () {
      final PeriodRange r = PeriodRange.custom(
        DateTime(2026, 12),
        DateTime(2026, 12, 10),
      );
      expect(r.previous.start, DateTime(2026, 11, 21));
      expect(r.previous.end, DateTime(2026, 12));
      expect(r.next.start, DateTime(2026, 12, 11));
    });
  });

  test('содержит: начало входит, конец — нет', () {
    final PeriodRange dec = PeriodRange.of(
      PeriodType.month,
      DateTime(2026, 12),
    );
    expect(dec.contains(DateTime(2026, 12)), isTrue);
    expect(dec.contains(DateTime(2026, 12, 31, 23, 59)), isTrue);
    expect(dec.contains(DateTime(2027)), isFalse);
    expect(dec.contains(DateTime(2026, 11, 30, 23, 59)), isFalse);
  });

  test('прошло дней к сегодня: идущий — по сегодня, прошлый — все', () {
    final DateTime today = DateTime(2026, 12, 17, 14, 32);
    final PeriodRange dec = PeriodRange.of(PeriodType.month, today);
    expect(dec.elapsedDays(today), 17);
    expect(dec.isCurrent(today), isTrue);
    expect(dec.previous.elapsedDays(today), 30);
    expect(dec.previous.isCurrent(today), isFalse);
    expect(dec.next.elapsedDays(today), 0);
  });

  test('первые дни периода: не дальше его конца', () {
    final PeriodRange feb = PeriodRange.of(PeriodType.month, DateTime(2026, 2));
    expect(feb.firstDays(17).end, DateTime(2026, 2, 18));
    expect(feb.firstDays(31).end, DateTime(2026, 3));
    expect(feb.firstDays(31).start, DateTime(2026, 2));
  });

  test('последние периоды типа: старые слева, текущий — последний', () {
    final List<PeriodRange> months = PeriodRange.recent(
      PeriodType.month,
      today: DateTime(2026, 2, 3),
      count: 3,
    );
    expect(months.map((PeriodRange r) => r.start), <DateTime>[
      DateTime(2025, 12),
      DateTime(2026),
      DateTime(2026, 2),
    ]);
  });
}
