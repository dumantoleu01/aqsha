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
class SkinPreview extends StatelessWidget {
  const SkinPreview({super.key, required this.skin, required this.brightness});

  final AppSkin skin;
  final Brightness brightness;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: MediaQuery.withNoTextScaling(
        child: Theme(
          data: AppTheme.of(skin, brightness),
          child: const _PreviewArt(),
        ),
      ),
    );
  }
}

class _PreviewArt extends StatelessWidget {
  const _PreviewArt();

  /// Сумма, как на дашборде макета.
  static const Money _amount = Money(18640000);

  /// Продукты, кафе, транспорт, жильё — первые категории макета.
  static const List<int> _categories = <int>[0, 2, 1, 3];

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SkinTokens t = context.skin;
    return Container(
      height: 112,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _MiniCard(amount: _amount.format(), tokens: t),
          ),
          const SizedBox(width: 12),
          _AccentButton(tokens: t),
        ],
      ),
    );
  }
}

class _MiniCard extends StatelessWidget {
  const _MiniCard({required this.amount, required this.tokens});

  final String amount;
  final SkinTokens tokens;

  @override
  Widget build(BuildContext context) {
    final SkinTokens t = tokens;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
                  fontSize: 22,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                  color: t.ink,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              for (final int i in _PreviewArt._categories) ...<Widget>[
                _Dot(
                  color: t.categoryColor(
                    CategoryVisuals.colors[i],
                    fallback: t.muted,
                  ),
                ),
                const SizedBox(width: 6),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey<String>('skin-dot'),
      width: 14,
      height: 14,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

/// Кнопка «+» цвета акцента с радиусом стиля.
class _AccentButton extends StatelessWidget {
  const _AccentButton({required this.tokens});

  final SkinTokens tokens;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: tokens.accent,
        borderRadius: BorderRadius.circular(tokens.controlRadius * 0.85),
      ),
      child: Icon(Icons.add, color: tokens.onAccent, size: 22),
    );
  }
}
