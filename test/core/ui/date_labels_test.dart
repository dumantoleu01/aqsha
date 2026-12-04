import 'package:aqsha/core/ui/date_labels.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ru');
    await initializeDateFormatting('kk');
  });

  test('название месяца — именительный падеж, с заглавной', () {
    expect(monthTitle(DateTime(2026, 12, 4), 'ru'), 'Декабрь');
    expect(monthTitle(DateTime(2026, 12, 4), 'kk'), 'Желтоқсан');
  });

  test('короткие дни недели с заглавной, с первого дня недели локали', () {
    expect(shortWeekdays('ru', firstDayOfWeekIndex: 1), <String>[
      'Пн',
      'Вт',
      'Ср',
      'Чт',
      'Пт',
      'Сб',
      'Вс',
    ]);
    expect(shortWeekdays('kk', firstDayOfWeekIndex: 1).first, 'Дс');
    expect(shortWeekdays('ru', firstDayOfWeekIndex: 0).first, 'Вс');
  });

  test('заголовок дня в месяце: число и месяц, день недели коротко', () {
    expect(dayAndMonth(DateTime(2026, 12, 17), 'ru'), '17 декабря');
    expect(weekdayShort(DateTime(2026, 12, 17), 'ru'), 'чт');
    expect(dayAndMonth(DateTime(2026, 12, 17), 'kk'), contains('17'));
  });

  test('короткое имя месяца для сетки — с заглавной, без точки', () {
    expect(shortMonthName(DateTime(2026, 1), 'ru'), 'Янв');
    expect(shortMonthName(DateTime(2026, 5), 'ru'), 'Май');
    expect(shortMonthName(DateTime(2026, 12), 'kk').endsWith('.'), isFalse);
  });
}
