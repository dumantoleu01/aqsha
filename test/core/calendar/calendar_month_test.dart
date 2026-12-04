import 'package:aqsha/core/calendar/calendar_month.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('месяц даты: без дня и времени, равен такому же месяцу', () {
    expect(
      CalendarMonth.of(DateTime(2026, 12, 17, 14, 32)),
      const CalendarMonth(2026, 12),
    );
  });

  test('границы: с полуночи 1-го числа до 1-го числа следующего', () {
    const CalendarMonth dec = CalendarMonth(2026, 12);
    expect(dec.start, DateTime(2026, 12));
    expect(dec.end, DateTime(2027));
    expect(dec.daysInMonth, 31);
    expect(const CalendarMonth(2028, 2).daysInMonth, 29);
  });

  test('соседние месяцы через границу года', () {
    expect(const CalendarMonth(2026, 12).next, const CalendarMonth(2027, 1));
    expect(
      const CalendarMonth(2027, 1).previous,
      const CalendarMonth(2026, 12),
    );
    expect(
      const CalendarMonth(2026, 3).plus(-14),
      const CalendarMonth(2025, 1),
    );
  });

  test('сколько месяцев от одного до другого и порядок', () {
    const CalendarMonth dec = CalendarMonth(2026, 12);
    expect(const CalendarMonth(2025, 11).monthsUntil(dec), 13);
    expect(dec.monthsUntil(const CalendarMonth(2026, 10)), -2);
    expect(dec.isAfter(const CalendarMonth(2026, 11)), isTrue);
    expect(dec.isAfter(dec), isFalse);
  });

  test('день месяца и проверка, что дата в этом месяце', () {
    const CalendarMonth dec = CalendarMonth(2026, 12);
    expect(dec.day(17), DateTime(2026, 12, 17));
    expect(dec.contains(DateTime(2026, 12, 31, 23, 59)), isTrue);
    expect(dec.contains(DateTime(2027, 1, 1)), isFalse);
  });

  test('текст «2026-12» туда и обратно; мусор — null', () {
    expect(const CalendarMonth(2026, 3).toString(), '2026-03');
    expect(CalendarMonth.tryParse('2026-03'), const CalendarMonth(2026, 3));
    expect(CalendarMonth.tryParse('2026-13'), isNull);
    expect(CalendarMonth.tryParse('декабрь'), isNull);
    expect(CalendarMonth.tryParse(null), isNull);
  });
}
