import 'dart:ui';

import 'package:aqsha/core/money/money.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/skin_tokens.dart';
import 'package:aqsha/features/home_widget/data/home_widget_snapshot.dart';
import 'package:aqsha/features/home_widget/domain/home_widget_figures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ru');
    await initializeDateFormatting('kk');
  });

  final HomeWidgetFigures withBudget = HomeWidgetFigures(
    date: DateTime(2026, 12, 17),
    day: 17,
    daysInMonth: 31,
    spentTodayMinor: 664000,
    allowanceMinor: 757000,
    tomorrowAllowanceMinor: 811428,
    monthSpentMinor: 18640000,
    budgetLimitMinor: 30000000,
  );

  String m(int minor) => Money(minor).roundedToMajor().format();

  test('малый и средний: строки ru, доли полос, дата «сегодня»', () {
    final Map<String, Object?> s = homeWidgetSnapshot(
      figures: withBudget,
      languageCode: 'ru',
      skin: AppSkin.tun,
      theme: 'system',
    );
    expect(s['date'], '2026-12-17');
    expect(s['monthKey'], '2026-12');
    expect(s['theme'], 'system');

    final Map<String, Object?> today = s['today']! as Map<String, Object?>;
    expect(today['label'], 'Сегодня');
    expect(today['value'], m(664000));
    expect(today['zero'], m(0));
    expect(today['footer'], 'из ≈ ${m(757000)}');
    expect(today['nextFooter'], 'из ≈ ${m(811428)}');
    expect(today['progress'], closeTo(664000 / 757000, 1e-9));
    expect(today['over'], isFalse);

    final Map<String, Object?> month = s['month']! as Map<String, Object?>;
    expect(month['title'], 'Декабрь');
    expect(month['days'], '17 из 31 дня');
    expect(month['spentLabel'], 'Потрачено');
    expect(month['spent'], m(18640000));
    expect(month['leftLabel'], 'Осталось');
    expect(month['left'], m(11360000));
    expect(month['over'], isFalse);
    expect(month['progress'], closeTo(18640000 / 30000000, 1e-9));
    expect(month['pace'], closeTo(17 / 31, 1e-9));
    expect(month['footerLeft'], 'бюджет ${m(30000000)}');
    expect(month['footerRight'], '≈ ${m(757333)} в день');
  });

  test('без общего бюджета: без «осталось», полоса — дни месяца', () {
    final Map<String, Object?> s = homeWidgetSnapshot(
      figures: withBudget.copyWith(budgetLimitMinor: null),
      languageCode: 'ru',
      skin: AppSkin.tun,
      theme: 'light',
    );
    final Map<String, Object?> month = s['month']! as Map<String, Object?>;
    expect(month['leftLabel'], '');
    expect(month['left'], '');
    expect(month['progress'], closeTo(17 / 31, 1e-9));
    expect(month['pace'], -1.0);
    expect(month['footerLeft'], '');
    expect(month['footerRight'], 'в среднем ${m(18640000 ~/ 17)} в день');
  });

  test('перерасход и «можно сегодня» не из чего считать', () {
    final Map<String, Object?> s = homeWidgetSnapshot(
      figures: withBudget.copyWith(
        monthSpentMinor: 31000000,
        allowanceMinor: null,
        tomorrowAllowanceMinor: null,
      ),
      languageCode: 'kk',
      skin: AppSkin.dala,
      theme: 'dark',
    );
    final Map<String, Object?> today = s['today']! as Map<String, Object?>;
    expect(today['label'], 'Бүгін');
    expect(today['footer'], '');
    expect(today['progress'], -1.0);
    final Map<String, Object?> month = s['month']! as Map<String, Object?>;
    expect(month['title'], 'Желтоқсан');
    expect(month['leftLabel'], 'Артық жұмсалды');
    expect(month['left'], m(1000000));
    expect(month['over'], isTrue);
    expect(month['progress'], 1.0);
  });

  test('цвета стиля для светлой и тёмной темы', () {
    final Map<String, Object?> s = homeWidgetSnapshot(
      figures: withBudget,
      languageCode: 'ru',
      skin: AppSkin.pop,
      theme: 'system',
    );
    final Map<String, Object?> colors = s['colors']! as Map<String, Object?>;
    for (final Brightness b in Brightness.values) {
      final SkinTokens t = SkinTokens.of(AppSkin.pop, b);
      final Map<String, Object?> c = colors[b.name]! as Map<String, Object?>;
      expect(c['surface'], t.surface.toARGB32());
      expect(c['ink'], t.ink.toARGB32());
      expect(c['accent'], t.accent.toARGB32());
      expect(c['error'], t.error.toARGB32());
    }
  });
}
