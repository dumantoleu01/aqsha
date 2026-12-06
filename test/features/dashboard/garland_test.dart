import 'package:aqsha/features/dashboard/domain/daily_spend.dart';
import 'package:aqsha/features/dashboard/domain/garland.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  DailySpend december(Map<int, int> byDay, {int today = 4}) =>
      DailySpend.fromDates(<DateTime, int>{
        for (final MapEntry<int, int> d in byDay.entries)
          DateTime(2026, 12, d.key): d.value,
      }, today: DateTime(2026, 12, today));

  test('лампочка на каждый день месяца; будущие погашены', () {
    final List<Bulb> bulbs = garlandBulbs(
      december(const <int, int>{}),
      targetMinor: 3100000,
    );
    expect(bulbs, hasLength(31));
    expect(bulbs.take(4).every((Bulb b) => b != Bulb.unlit), isTrue);
    expect(bulbs.skip(4).every((Bulb b) => b == Bulb.unlit), isTrue);
  });

  test('день выше темпа дня — красный, в пределах — праздничный', () {
    // Темп дня — 31 000 ₸ / 31 = 1 000 ₸.
    final List<Bulb> bulbs = garlandBulbs(
      december(const <int, int>{1: 50000, 2: 150000, 3: 100000}),
      targetMinor: 3100000,
    );
    expect(bulbs.take(4), <Bulb>[Bulb.lit, Bulb.over, Bulb.lit, Bulb.lit]);
  });

  test('без цели темпа — все прошедшие дни просто горят', () {
    final List<Bulb> bulbs = garlandBulbs(
      december(const <int, int>{2: 9999999}),
      targetMinor: null,
    );
    expect(bulbs.take(4).every((Bulb b) => b == Bulb.lit), isTrue);
  });
}
