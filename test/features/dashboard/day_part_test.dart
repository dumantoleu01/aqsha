import 'package:aqsha/features/dashboard/presentation/day_part.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('часть суток по часу: границы 5, 12, 18 и 23', () {
    DayPart at(int hour) => DayPart.of(DateTime(2026, 12, 4, hour, 30));
    expect(at(4), DayPart.night);
    expect(at(5), DayPart.morning);
    expect(at(11), DayPart.morning);
    expect(at(12), DayPart.day);
    expect(at(17), DayPart.day);
    expect(at(18), DayPart.evening);
    expect(at(22), DayPart.evening);
    expect(at(23), DayPart.night);
    expect(at(0), DayPart.night);
  });
}
