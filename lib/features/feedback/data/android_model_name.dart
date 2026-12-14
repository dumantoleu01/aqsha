/// Модель Android-телефона для таблицы отзывов: «Samsung SM-A546E».
/// Бренд — с заглавной буквы; если модель уже начинается с бренда
/// («Xiaomi 13T»), бренд не повторяется.
String androidModelName(String manufacturer, String model) {
  final String brand = manufacturer.trim();
  final String name = model.trim();
  if (name.toLowerCase().startsWith(brand.toLowerCase())) return name;
  final String title = brand.isEmpty
      ? brand
      : brand[0].toUpperCase() + brand.substring(1);
  return name.isEmpty ? title : '$title $name';
}
