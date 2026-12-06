import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/features/festive/domain/festive_window.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  FestiveSeason? on(int y, int m, int d, [int h = 12]) =>
      festiveSeasonOn(DateTime(y, m, d, h));

  test('«Тәуелсіздік» — с 14 по 17 декабря включительно', () {
    expect(on(2026, 12, 13), isNull);
    expect(on(2026, 12, 14, 0)?.skin, AppSkin.tauelsizdik);
    expect(on(2026, 12, 16)?.skin, AppSkin.tauelsizdik);
    expect(on(2026, 12, 17, 23)?.skin, AppSkin.tauelsizdik);
    expect(on(2026, 12, 18), isNull);
  });

  test('«Жаңа жыл» — с 20 декабря по 10 января, через границу года', () {
    expect(on(2026, 12, 19), isNull);
    expect(on(2026, 12, 20)?.skin, AppSkin.janaJyl);
    expect(on(2026, 12, 31)?.skin, AppSkin.janaJyl);
    expect(on(2027, 1, 1)?.skin, AppSkin.janaJyl);
    expect(on(2027, 1, 10, 23)?.skin, AppSkin.janaJyl);
    expect(on(2027, 1, 11), isNull);
  });

  test('сезон помнит год начала: 5 января — новогодний сезон 2026 года', () {
    expect(on(2026, 12, 25)?.key, 'janaJyl-2026');
    expect(on(2027, 1, 5)?.key, 'janaJyl-2026');
    expect(on(2027, 12, 25)?.key, 'janaJyl-2027');
    expect(on(2026, 12, 15)?.key, 'tauelsizdik-2026');
  });

  test('весной и летом праздников нет', () {
    for (int month = 2; month <= 11; month++) {
      expect(on(2027, month, 15), isNull, reason: '$month');
    }
  });
}
