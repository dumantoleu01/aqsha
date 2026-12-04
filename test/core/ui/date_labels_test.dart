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
}
