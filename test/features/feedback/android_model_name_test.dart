import 'package:aqsha/features/feedback/data/android_model_name.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const List<(String, String, String)> cases = <(String, String, String)>[
    // Samsung отдаёт бренд строчными, а модель — артикулом.
    ('samsung', 'SM-A546E', 'Samsung SM-A546E'),
    ('Google', 'Pixel 8', 'Google Pixel 8'),
    // Бренд уже в модели — не повторяем.
    ('Xiaomi', 'Xiaomi 13T', 'Xiaomi 13T'),
    ('OnePlus', 'oneplus 12', 'oneplus 12'),
    // Модели нет — хотя бы бренд.
    ('HUAWEI', '', 'HUAWEI'),
  ];

  for (final (String brand, String model, String want) in cases) {
    test('$brand + «$model» → «$want»', () {
      expect(androidModelName(brand, model), want);
    });
  }
}
