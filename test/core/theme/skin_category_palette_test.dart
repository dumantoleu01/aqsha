import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/skin_category_palette.dart';
import 'package:aqsha/core/ui/category_visuals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Классический цвет стартовой категории → роль в макете
/// (`redesign-directions.html`, поле `cats`).
const Map<String, int> _seed = <String, int>{
  'food': 0xFF4CAF50, // Продукты
  'bus': 0xFF3F51B5, // Транспорт
  'cafe': 0xFFFF9800, // Кафе
  'home': 0xFF795548, // Жильё
  'health': 0xFFE91E63, // Здоровье
  'cloth': 0xFF9C27B0, // Одежда
  'gift': 0xFFCDDC39, // Подарки
  'more': 0xFF607D8B, // Другое
};

/// Цвета категорий из макета: стиль → яркость → роль.
const Map<AppSkin, Map<Brightness, Map<String, int>>> _mockup =
    <AppSkin, Map<Brightness, Map<String, int>>>{
      AppSkin.tun: <Brightness, Map<String, int>>{
        Brightness.light: <String, int>{
          'food': 0xFF17A864,
          'cafe': 0xFFF08A24,
          'bus': 0xFF3D6BF0,
          'home': 0xFF8B6BF0,
          'health': 0xFFE8457A,
          'gift': 0xFFC2A10F,
          'cloth': 0xFFA54CE0,
          'more': 0xFF7A869A,
        },
        Brightness.dark: <String, int>{
          'food': 0xFF38D98A,
          'cafe': 0xFFFFA24A,
          'bus': 0xFF6E95FF,
          'home': 0xFFA792FF,
          'health': 0xFFFF6F9C,
          'gift': 0xFFE8C53A,
          'cloth': 0xFFC47CFF,
          'more': 0xFF8C98AE,
        },
      },
      AppSkin.dala: <Brightness, Map<String, int>>{
        Brightness.light: <String, int>{
          'food': 0xFF5A7D4F,
          'cafe': 0xFFC9A227,
          'bus': 0xFF3E6E8E,
          'home': 0xFF9C6644,
          'health': 0xFFB5495B,
          'gift': 0xFFD08C3A,
          'cloth': 0xFF7A5C8E,
          'more': 0xFF8A7C6A,
        },
        Brightness.dark: <String, int>{
          'food': 0xFF8DB580,
          'cafe': 0xFFE0BE57,
          'bus': 0xFF7FA8C6,
          'home': 0xFFC99572,
          'health': 0xFFE07A8C,
          'gift': 0xFFE8A95E,
          'cloth': 0xFFB095C4,
          'more': 0xFFA8998A,
        },
      },
      AppSkin.pop: <Brightness, Map<String, int>>{
        Brightness.light: <String, int>{
          'food': 0xFF22C55E,
          'cafe': 0xFFFF9F1C,
          'bus': 0xFF3B82F6,
          'home': 0xFFA855F7,
          'health': 0xFFF43F5E,
          'gift': 0xFFEAB308,
          'cloth': 0xFFEC4899,
          'more': 0xFF64748B,
        },
        Brightness.dark: <String, int>{
          'food': 0xFF4ADE80,
          'cafe': 0xFFFFB347,
          'bus': 0xFF60A5FA,
          'home': 0xFFC084FC,
          'health': 0xFFFB7185,
          'gift': 0xFFFACC15,
          'cloth': 0xFFF472B6,
          'more': 0xFF94A3B8,
        },
      },
    };

void main() {
  for (final MapEntry<AppSkin, Map<Brightness, Map<String, int>>> skin
      in _mockup.entries) {
    for (final MapEntry<Brightness, Map<String, int>> mode
        in skin.value.entries) {
      test('${skin.key.name}/${mode.key.name}: стартовые категории — '
          'цвета из макета', () {
        for (final MapEntry<String, int> role in mode.value.entries) {
          expect(
            SkinCategoryPalette.resolve(_seed[role.key]!, skin.key, mode.key),
            role.value,
            reason: role.key,
          );
        }
      });
    }
  }

  test('«Классика» — цвета как в БД', () {
    for (final Brightness b in Brightness.values) {
      for (final int color in CategoryVisuals.knownColors) {
        expect(SkinCategoryPalette.resolve(color, AppSkin.classic, b), color);
      }
    }
  });

  test('свой цвет вне палитры остаётся как есть во всех стилях', () {
    for (final AppSkin skin in AppSkin.values) {
      for (final Brightness b in Brightness.values) {
        expect(SkinCategoryPalette.resolve(0xFF123456, skin, b), 0xFF123456);
      }
    }
  });

  test('у всегда тёмных стилей светлая палитра — та же тёмная', () {
    for (final AppSkin skin in <AppSkin>[AppSkin.qara, AppSkin.janaJyl]) {
      expect(
        SkinCategoryPalette.of(skin, Brightness.light),
        SkinCategoryPalette.of(skin, Brightness.dark),
      );
    }
  });

  test('в каждом новом стиле все цвета палитры перекрашены и различны', () {
    for (final AppSkin skin in <AppSkin>[
      AppSkin.tun,
      AppSkin.dala,
      AppSkin.pop,
      AppSkin.qara,
      AppSkin.janaJyl,
      AppSkin.tauelsizdik,
    ]) {
      for (final Brightness b in Brightness.values) {
        final List<int> mapped = <int>[
          for (final int c in CategoryVisuals.knownColors)
            SkinCategoryPalette.resolve(c, skin, b),
        ];
        expect(mapped.toSet(), hasLength(CategoryVisuals.knownColors.length));
        expect(
          mapped.toSet().intersection(CategoryVisuals.knownColors.toSet()),
          isEmpty,
          reason: '${skin.name}/${b.name}',
        );
      }
    }
  });

  test('цвет «Подарок» (доход) из стартовых категорий тоже перекрашен', () {
    expect(
      SkinCategoryPalette.resolve(0xFFAD1457, AppSkin.tun, Brightness.light),
      isNot(0xFFAD1457),
    );
    expect(CategoryVisuals.colors, isNot(contains(0xFFAD1457)));
  });
}
