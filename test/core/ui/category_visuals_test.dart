import 'package:aqsha/core/ui/category_visuals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('у каждой иконки палитры есть свой SF Symbol', () {
    final Set<String> symbols = <String>{};
    for (final IconData icon in CategoryVisuals.icons) {
      final String symbol = CategoryVisuals.sfSymbolFor(icon.codePoint);
      expect(symbol, isNotEmpty);
      symbols.add(symbol);
    }
    expect(symbols, hasLength(CategoryVisuals.icons.length));
  });

  test('ключевые соответствия из плана', () {
    expect(
      CategoryVisuals.sfSymbolFor(Icons.shopping_cart.codePoint),
      'cart.fill',
    );
    expect(
      CategoryVisuals.sfSymbolFor(Icons.restaurant.codePoint),
      'fork.knife',
    );
    expect(
      CategoryVisuals.sfSymbolFor(Icons.child_care.codePoint),
      'figure.and.child.holdinghands',
    );
    expect(CategoryVisuals.sfSymbolFor(Icons.savings.codePoint), 'banknote');
  });

  test('значки новых категорий есть в палитре и на iPhone', () {
    final Map<IconData, String> added = <IconData, String>{
      Icons.shopping_bag: 'bag.fill', // Покупки
      Icons.account_balance: 'building.columns.fill', // Кредит
      Icons.people: 'person.2.fill', // Переводы
      Icons.autorenew: 'arrow.triangle.2.circlepath', // Подписки
    };
    for (final MapEntry<IconData, String> e in added.entries) {
      expect(CategoryVisuals.icons, contains(e.key));
      expect(CategoryVisuals.iconFromCodePoint(e.key.codePoint), e.key);
      expect(CategoryVisuals.sfSymbolFor(e.key.codePoint), e.value);
    }
  });

  test('неизвестная или пустая иконка → символ «Другое»', () {
    expect(CategoryVisuals.sfSymbolFor(null), 'square.grid.2x2.fill');
    expect(CategoryVisuals.sfSymbolFor(1), 'square.grid.2x2.fill');
  });
}
