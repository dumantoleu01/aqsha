import 'package:aqsha/features/reports/domain/period_range.dart';
import 'package:aqsha/features/reports/presentation/period_labels.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  final AppLocalizations ru = lookupAppLocalizations(const Locale('ru'));
  final AppLocalizations kk = lookupAppLocalizations(const Locale('kk'));
  final DateTime today = DateTime(2026, 12, 17, 14);

  setUpAll(() async {
    await initializeDateFormatting('ru');
    await initializeDateFormatting('kk');
  });

  PeriodRange month(int y, int m) =>
      PeriodRange.of(PeriodType.month, DateTime(y, m));

  group('вкладка периода', () {
    String chip(AppLocalizations l, PeriodRange r, String lang) =>
        periodChipLabel(l, r, today: today, lang: lang);

    test('текущие — «Этот месяц», «Эта неделя», «Этот год»', () {
      expect(chip(ru, month(2026, 12), 'ru'), 'Этот месяц');
      expect(chip(kk, month(2026, 12), 'kk'), 'Осы ай');
      expect(
        chip(ru, PeriodRange.of(PeriodType.week, today), 'ru'),
        'Эта неделя',
      );
      expect(
        chip(ru, PeriodRange.of(PeriodType.year, today), 'ru'),
        'Этот год',
      );
    });

    test('месяц коротко, другой год — с годом', () {
      expect(chip(ru, month(2026, 11), 'ru'), 'Нояб');
      expect(chip(ru, month(2025, 12), 'ru'), 'Дек 2025');
      expect(
        chip(ru, PeriodRange.of(PeriodType.year, DateTime(2025)), 'ru'),
        '2025',
      );
    });

    test('неделя: дни через границу месяца', () {
      expect(
        chip(ru, PeriodRange.of(PeriodType.week, DateTime(2026, 11, 25)), 'ru'),
        '23–29 нояб.',
      );
      expect(
        chip(ru, PeriodRange.of(PeriodType.week, DateTime(2026, 12, 2)), 'ru'),
        '30 нояб. – 6 дек.',
      );
      expect(
        chip(ru, PeriodRange.of(PeriodType.week, DateTime(2026, 11, 2)), 'ru'),
        '2–8 нояб.',
      );
      expect(
        chip(ru, PeriodRange.of(PeriodType.week, DateTime(2026, 9, 30)), 'ru'),
        '28 сент. – 4 окт.',
      );
    });
  });

  group('дни периода', () {
    test('в одном месяце: «1–17 декабря», kk — «1–17 желтоқсан»', () {
      final PeriodRange r = PeriodRange.custom(
        DateTime(2026, 12),
        DateTime(2026, 12, 17),
      );
      expect(dayRangeLabel(r, 'ru', today: today), '1–17 декабря');
      expect(dayRangeLabel(r, 'kk', today: today), '1–17 желтоқсан');
    });

    test('один день и другой год', () {
      final PeriodRange day = PeriodRange.custom(
        DateTime(2026, 12, 3),
        DateTime(2026, 12, 3),
      );
      expect(dayRangeLabel(day, 'ru', today: today), '3 декабря');
      expect(
        dayRangeLabel(month(2025, 11), 'ru', today: today),
        '1–30 ноября 2025',
      );
    });

    test('через границу года — обе даты с годом', () {
      final PeriodRange r = PeriodRange.custom(
        DateTime(2025, 12, 28),
        DateTime(2026, 1, 3),
      );
      expect(
        dayRangeLabel(r, 'ru', today: today),
        // Перед «г.» intl ставит узкий неразрывный пробел.
        '28 дек. 2025\u202fг. – 3 янв. 2026\u202fг.',
      );
    });
  });

  test('подписи столбиков: месяц, неделя, год', () {
    expect(barLabel(month(2026, 7), 'ru'), 'Июль');
    expect(
      barLabel(PeriodRange.of(PeriodType.week, DateTime(2026, 11, 25)), 'ru'),
      '23 нояб.',
    );
    expect(
      barLabel(PeriodRange.of(PeriodType.year, DateTime(2025)), 'ru'),
      '2025',
    );
  });

  test('с чем сравниваем — по типу периода', () {
    expect(previousPeriodLabel(ru, PeriodType.month), 'в предыдущем месяце');
    expect(previousPeriodLabel(kk, PeriodType.week), 'алдыңғы аптамен');
    expect(previousPeriodLabel(ru, PeriodType.custom), 'в предыдущем периоде');
  });
}
