import 'package:flutter/material.dart';

import '../ui/category_visuals.dart';
import 'app_skin.dart';

/// Цвета категорий в стиле: в БД хранится цвет из
/// [CategoryVisuals.knownColors], а на экране и в снимке для окошка — оттенок
/// того же индекса из палитры стиля и яркости.
///
/// Первые восемь ролей (продукты, транспорт, кафе, жильё, здоровье, одежда,
/// подарки, другое) — цвета макета `redesign-directions.html`; остальные
/// подобраны в той же гамме так, чтобы любые два цвета палитры различались
/// (ΔE76 ≥ 12). Цвет вне палитры (выбран не из списка) остаётся как есть.
abstract final class SkinCategoryPalette {
  /// Палитра стиля, индекс в индекс с [CategoryVisuals.knownColors]:
  /// продукты, транспорт, кафе, жильё, здоровье, одежда, развлечения, связь,
  /// образование, дети, подарки, другое, зарплата, подработка, подарок.
  static List<int> of(AppSkin skin, Brightness brightness) {
    final bool dark = skin.brightnessFor(brightness) == Brightness.dark;
    return switch (skin) {
      AppSkin.tun => dark ? _tunDark : _tunLight,
      AppSkin.dala => dark ? _dalaDark : _dalaLight,
      AppSkin.pop => dark ? _popDark : _popLight,
      AppSkin.qara => _qara,
      AppSkin.janaJyl => _janaJyl,
      AppSkin.tauelsizdik => dark ? _tauDark : _tauLight,
      AppSkin.classic => CategoryVisuals.knownColors,
    };
  }

  /// Цвет [argb] из БД в стиле [skin] и яркости [brightness].
  static int resolve(int argb, AppSkin skin, Brightness brightness) {
    final int index = CategoryVisuals.knownColors.indexOf(argb);
    if (index < 0) return argb;
    return of(skin, brightness)[index];
  }

  static const List<int> _tunLight = <int>[
    0xFF17A864, 0xFF3D6BF0, 0xFFF08A24, 0xFF8B6BF0, 0xFFE8457A, //
    0xFFA54CE0, 0xFFE0443C, 0xFF12A8C9, 0xFF0E9C8E, 0xFF7DB52B, //
    0xFFC2A10F, 0xFF7A869A, 0xFF0E7A4A, 0xFF1B78C9, 0xFFB8336A, //
  ];

  static const List<int> _tunDark = <int>[
    0xFF38D98A, 0xFF6E95FF, 0xFFFFA24A, 0xFFA792FF, 0xFFFF6F9C, //
    0xFFC47CFF, 0xFFFF6B5E, 0xFF4FD3F0, 0xFF3DD6C2, 0xFFA6E05A, //
    0xFFE8C53A, 0xFF8C98AE, 0xFF1E9E5E, 0xFF56A6F5, 0xFFE36BD6, //
  ];

  static const List<int> _dalaLight = <int>[
    0xFF5A7D4F, 0xFF3E6E8E, 0xFFC9A227, 0xFF9C6644, 0xFFB5495B, //
    0xFF7A5C8E, 0xFFA33A2F, 0xFF3F8A86, 0xFF5B5F97, 0xFF8E9A3A, //
    0xFFD08C3A, 0xFF8A7C6A, 0xFF2D5A45, 0xFF24436B, 0xFF8E3B6E, //
  ];

  static const List<int> _dalaDark = <int>[
    0xFF8DB580, 0xFF7FA8C6, 0xFFE0BE57, 0xFFC99572, 0xFFE07A8C, //
    0xFFB095C4, 0xFFD9614F, 0xFF6FC0B5, 0xFF9C9FE0, 0xFFBCC46A, //
    0xFFE8A95E, 0xFFA8998A, 0xFF5E9C7E, 0xFF5F86C4, 0xFFD483B8, //
  ];

  static const List<int> _popLight = <int>[
    0xFF22C55E, 0xFF3B82F6, 0xFFFF9F1C, 0xFFA855F7, 0xFFF43F5E, //
    0xFFEC4899, 0xFFDC2626, 0xFF06B6D4, 0xFF14B8A6, 0xFF65A30D, //
    0xFFEAB308, 0xFF64748B, 0xFF15803D, 0xFF6366F1, 0xFFC026D3, //
  ];

  static const List<int> _popDark = <int>[
    0xFF4ADE80, 0xFF60A5FA, 0xFFFFB347, 0xFFC084FC, 0xFFFB7185, //
    0xFFF472B6, 0xFFEF4444, 0xFF22D3EE, 0xFF2DD4BF, 0xFFA3E635, //
    0xFFFACC15, 0xFF94A3B8, 0xFF16A34A, 0xFF818CF8, 0xFFE879F9, //
  ];

  // Этап 9. ΔE76 ≥ 12 между любыми двумя, контраст с карточкой ≥ 3 : 1.

  /// «Қара»: неон на чёрном, продукты — лаймовые.
  static const List<int> _qara = <int>[
    0xFF9BE15D, 0xFF5B9DFF, 0xFFFFB547, 0xFFB18CFF, 0xFFFF6B9A, //
    0xFFE07CFF, 0xFFFF7A59, 0xFF4FD8F0, 0xFF2FC9A8, 0xFFD8E84E, //
    0xFFF5C842, 0xFFA3A3A3, 0xFF3DDC84, 0xFF8F9BFF, 0xFFFF9ED8, //
  ];

  /// «Жаңа жыл»: ёлочные шары — красный, золото, зелёный, лёд.
  static const List<int> _janaJyl = <int>[
    0xFF4ADE80, 0xFF7CC4FF, 0xFFFFC857, 0xFFB79CFF, 0xFFFF5A5F, //
    0xFFFF8FB1, 0xFFFF9F43, 0xFF5EE6F0, 0xFF2DD4BF, 0xFFC6F24E, //
    0xFFE9A8FF, 0xFF9FB3D1, 0xFF38C172, 0xFF6A8CFF, 0xFFFF7AC6, //
  ];

  static const List<int> _tauLight = <int>[
    0xFF1E9E5A, 0xFF2F6FD6, 0xFFC47400, 0xFF7B5CD6, 0xFFD63A6E, //
    0xFFA14CD6, 0xFFD9483B, 0xFF0A9CC2, 0xFF0E9484, 0xFF5A9216, //
    0xFFAE8900, 0xFF6E8790, 0xFF147A4A, 0xFF1D4FA8, 0xFF93307F, //
  ];

  static const List<int> _tauDark = <int>[
    0xFF3DDC84, 0xFF6EA8FF, 0xFFFFB84D, 0xFFA992FF, 0xFFFF6F9C, //
    0xFFD084FF, 0xFFFF7A66, 0xFF35C9E3, 0xFF3DD6C2, 0xFFA6E05A, //
    0xFFFFCB3D, 0xFF8DA9B3, 0xFF20A862, 0xFF4F86E8, 0xFFF07ACB, //
  ];
}
