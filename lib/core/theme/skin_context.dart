import 'package:flutter/material.dart';

import 'skin_tokens.dart';
import 'skin_tokens_catalog.dart';

/// Токены стиля из темы: `context.skin.accent`,
/// `context.skin.categoryColor(...)`, `context.skin.display(...)`.
///
/// Если расширения в теме нет (голая `ThemeData` в тестах) — токены
/// «Классики» из схемы этой темы.
extension SkinContext on BuildContext {
  SkinTokens get skin {
    final ThemeData theme = Theme.of(this);
    return theme.extension<SkinTokens>() ??
        classicSkinTokens(theme.colorScheme);
  }
}
