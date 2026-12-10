import 'package:flutter/material.dart';

/// Палитра иконок и цветов для категорий + хелперы восстановления из БД.
///
/// В БД хранится только codePoint, но восстанавливаем мы его через поиск по
/// списку [icons] — константные `IconData` переживают tree-shaking шрифта в
/// релизной сборке, а собранный на лету `IconData(codePoint)` — нет
/// (в release иконки превратились бы в пустые квадраты).
abstract final class CategoryVisuals {
  static const List<IconData> icons = <IconData>[
    Icons.shopping_cart,
    Icons.restaurant,
    Icons.directions_bus,
    Icons.directions_car,
    Icons.home,
    Icons.local_hospital,
    Icons.checkroom,
    Icons.movie,
    Icons.wifi,
    Icons.school,
    Icons.child_care,
    Icons.card_giftcard,
    Icons.payments,
    Icons.work,
    Icons.redeem,
    Icons.fitness_center,
    Icons.pets,
    Icons.flight,
    Icons.local_cafe,
    Icons.local_grocery_store,
    Icons.phone_android,
    Icons.sports_esports,
    Icons.savings,
    Icons.shopping_bag,
    Icons.account_balance,
    Icons.people,
    Icons.autorenew,
    Icons.category,
  ];

  static const List<int> colors = <int>[
    0xFF4CAF50,
    0xFF3F51B5,
    0xFFFF9800,
    0xFF795548,
    0xFFE91E63,
    0xFF9C27B0,
    0xFFF44336,
    0xFF00BCD4,
    0xFF009688,
    0xFFFFC107,
    0xFFCDDC39,
    0xFF607D8B,
    0xFF2E7D32,
    0xFF1565C0,
  ];

  /// Цвета, которые есть только у стартовых категорий («Подарок» в
  /// доходах), а в палитре выбора их нет.
  static const List<int> seedOnlyColors = <int>[0xFFAD1457];

  /// Все «свои» цвета категорий: стили перекрашивают их по индексу
  /// (см. `SkinCategoryPalette`). Остальные цвета остаются как есть.
  static const List<int> knownColors = <int>[...colors, ...seedOnlyColors];

  /// Иконка по codePoint из БД. Ищем среди [icons]; если codePoint незнакомый
  /// (например, из старой версии палитры) — отдаём нейтральную заглушку.
  static IconData iconFromCodePoint(int? codePoint) {
    if (codePoint == null) return Icons.category;
    for (final IconData icon in icons) {
      if (icon.codePoint == codePoint) return icon;
    }
    return Icons.category;
  }

  /// Символ «Другое» — и для незнакомых иконок.
  static const String fallbackSfSymbol = 'square.grid.2x2.fill';

  /// Material-иконка → SF Symbol для окошка автозаписи на iOS (Swift
  /// рисует категории из снимка `capture_snapshot.json`).
  static final Map<int, String> _sfSymbols = <int, String>{
    Icons.shopping_cart.codePoint: 'cart.fill',
    Icons.restaurant.codePoint: 'fork.knife',
    Icons.directions_bus.codePoint: 'bus.fill',
    Icons.directions_car.codePoint: 'car.fill',
    Icons.home.codePoint: 'house.fill',
    Icons.local_hospital.codePoint: 'cross.case.fill',
    Icons.checkroom.codePoint: 'tshirt.fill',
    Icons.movie.codePoint: 'film.fill',
    Icons.wifi.codePoint: 'wifi',
    Icons.school.codePoint: 'graduationcap.fill',
    Icons.child_care.codePoint: 'figure.and.child.holdinghands',
    Icons.card_giftcard.codePoint: 'gift.fill',
    Icons.payments.codePoint: 'banknote.fill',
    Icons.work.codePoint: 'briefcase.fill',
    Icons.redeem.codePoint: 'giftcard.fill',
    Icons.fitness_center.codePoint: 'dumbbell.fill',
    Icons.pets.codePoint: 'pawprint.fill',
    Icons.flight.codePoint: 'airplane',
    Icons.local_cafe.codePoint: 'cup.and.saucer.fill',
    Icons.local_grocery_store.codePoint: 'basket.fill',
    Icons.phone_android.codePoint: 'iphone',
    Icons.sports_esports.codePoint: 'gamecontroller.fill',
    Icons.savings.codePoint: 'banknote',
    Icons.shopping_bag.codePoint: 'bag.fill',
    Icons.account_balance.codePoint: 'building.columns.fill',
    Icons.people.codePoint: 'person.2.fill',
    Icons.autorenew.codePoint: 'arrow.triangle.2.circlepath',
    Icons.category.codePoint: fallbackSfSymbol,
  };

  /// SF Symbol по codePoint из БД; незнакомый или `null` → [fallbackSfSymbol].
  static String sfSymbolFor(int? codePoint) =>
      _sfSymbols[codePoint] ?? fallbackSfSymbol;
}
