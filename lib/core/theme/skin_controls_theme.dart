import 'package:flutter/material.dart';

import 'skin_tokens.dart';

// Темы контролов нового стиля (поля, сегменты, навбар) — для `buildSkinTheme`.

/// Поля: заливка поверхностью, тонкая рамка, фокус — акцентом.
InputDecorationTheme skinInputs(SkinTokens t) {
  OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(t.controlRadius),
    borderSide: BorderSide(color: color, width: width),
  );
  return InputDecorationTheme(
    filled: true,
    fillColor: t.surface,
    border: border(t.line, 1),
    enabledBorder: border(t.line, 1),
    focusedBorder: border(t.accent, 1.6),
  );
}

/// Сегменты: выбранный — подложка акцента.
SegmentedButtonThemeData skinSegments(SkinTokens t, OutlinedBorder shape) {
  return SegmentedButtonThemeData(
    style: ButtonStyle(
      shape: WidgetStatePropertyAll<OutlinedBorder>(shape),
      side: WidgetStatePropertyAll<BorderSide>(BorderSide(color: t.line)),
      backgroundColor: WidgetStateProperty.resolveWith(
        (Set<WidgetState> s) =>
            s.contains(WidgetState.selected) ? t.accentContainer : t.surface,
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (Set<WidgetState> s) =>
            s.contains(WidgetState.selected) ? t.onAccentContainer : t.muted,
      ),
    ),
  );
}

/// Навбар как в макете: поверхность, выбранная вкладка — акцентом.
NavigationBarThemeData skinNavigation(SkinTokens t, TextTheme text) {
  bool on(Set<WidgetState> s) => s.contains(WidgetState.selected);
  return NavigationBarThemeData(
    elevation: 0,
    backgroundColor: t.surface,
    surfaceTintColor: Colors.transparent,
    indicatorColor: t.accentContainer,
    iconTheme: WidgetStateProperty.resolveWith(
      (Set<WidgetState> s) => IconThemeData(color: on(s) ? t.accent : t.muted),
    ),
    labelTextStyle: WidgetStateProperty.resolveWith(
      (Set<WidgetState> s) => text.labelMedium?.copyWith(
        color: on(s) ? t.accent : t.muted,
        fontWeight: on(s) ? FontWeight.w700 : FontWeight.w600,
      ),
    ),
  );
}
