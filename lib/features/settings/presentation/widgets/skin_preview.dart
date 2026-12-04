import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/app_skin.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/category_visuals.dart';

/// Живое превью стиля: фон, карточка с крупной суммой шрифтом стиля,
/// четыре цвета категорий и кнопка акцента — настоящими токенами под темой
/// самого стиля. Картинка: без семантики и без масштаба текста.
/// [compact] — уменьшенный вариант, когда светлое и тёмное превью стоят рядом.
class SkinPreview extends StatelessWidget {
  const SkinPreview({
    super.key,
    required this.skin,
    required this.brightness,
    this.compact = false,
  });

  final AppSkin skin;
  final Brightness brightness;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: MediaQuery.withNoTextScaling(
        child: Theme(
          data: AppTheme.of(skin, brightness),
          child: _PreviewArt(compact: compact),
        ),
      ),
    );
  }
}

class _PreviewArt extends StatelessWidget {
  const _PreviewArt({required this.compact});

  final bool compact;

  /// Сумма, как на дашборде макета.
  static const Money _amount = Money(18640000);

  /// Продукты, кафе, транспорт, жильё — первые категории макета.
  static const List<int> _categories = <int>[0, 2, 1, 3];

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SkinTokens t = context.skin;
    return Container(
      height: compact ? 92 : 112,
      padding: EdgeInsets.all(compact ? 8 : 12),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _MiniCard(
              amount: _amount.format(),
              tokens: t,
              compact: compact,
            ),
          ),
          SizedBox(width: compact ? 8 : 12),
          _AccentButton(tokens: t, size: compact ? 28 : 40),
        ],
      ),
    );
  }
}

class _MiniCard extends StatelessWidget {
  const _MiniCard({
    required this.amount,
    required this.tokens,
    required this.compact,
  });

  final String amount;
  final SkinTokens tokens;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final SkinTokens t = tokens;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 8 : 10,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color ?? t.surface,
        borderRadius: BorderRadius.circular(t.cardRadius * 0.75),
        boxShadow: <BoxShadow>[
          if (t.cardElevation > 0)
            BoxShadow(
              color: t.shadow,
              blurRadius: 4 * t.cardElevation,
              offset: Offset(0, t.cardElevation),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              amount,
              maxLines: 1,
              style: t.display(
                TextStyle(
                  fontSize: compact ? 17 : 22,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                  color: t.ink,
                ),
              ),
            ),
          ),
          SizedBox(height: compact ? 6 : 8),
          Row(
            children: <Widget>[
              for (final int i in _PreviewArt._categories) ...<Widget>[
                _Dot(
                  size: compact ? 9 : 14,
                  color: t.categoryColor(
                    CategoryVisuals.colors[i],
                    fallback: t.muted,
                  ),
                ),
                SizedBox(width: compact ? 4 : 6),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey<String>('skin-dot'),
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

/// Кнопка «+» цвета акцента с радиусом стиля.
class _AccentButton extends StatelessWidget {
  const _AccentButton({required this.tokens, required this.size});

  final SkinTokens tokens;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tokens.accent,
        borderRadius: BorderRadius.circular(
          tokens.controlRadius * 0.85 * size / 40,
        ),
      ),
      child: Icon(Icons.add, color: tokens.onAccent, size: size * 0.55),
    );
  }
}
