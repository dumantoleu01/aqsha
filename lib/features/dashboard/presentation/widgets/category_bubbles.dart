import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/category_visuals.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/category_fill.dart';

/// Пузыри категорий «Pop» по три в ряд: кружок заливается снизу по
/// [CategoryFill.ratio], под ним — имя и процент; сверх лимита — цветом
/// ошибки.
class CategoryBubbles extends StatelessWidget {
  const CategoryBubbles({super.key, required this.fills});

  final List<CategoryFill> fills;

  static Key bubbleKey(int? categoryId) =>
      ValueKey<String>('bubble-$categoryId');

  static const int _perRow = 3;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 14,
      children: <Widget>[
        for (int i = 0; i < fills.length; i += _perRow)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (int j = i; j < i + _perRow; j++)
                Expanded(
                  child: j < fills.length
                      ? _Bubble(fill: fills[j], index: j)
                      : const SizedBox(),
                ),
            ],
          ),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.fill, required this.index});

  final CategoryFill fill;

  /// Порядок — для «лесенки» заливки.
  final int index;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final String name = fill.category.name(lang);
    final String percent = '${fill.percent}%';
    return Semantics(
      key: CategoryBubbles.bubbleKey(fill.category.categoryId),
      label: <String>[
        name,
        percent,
        if (fill.isOver) l.dashOverLimit,
      ].join(', '),
      excludeSemantics: true,
      child: Column(
        children: <Widget>[
          _Circle(fill: fill, index: index),
          const SizedBox(height: 4),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: text.labelMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(
            percent,
            style: skin.amount(
              text.labelSmall!.copyWith(
                color: fill.isOver ? skin.error : skin.muted,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Кружок цвета категории со значком и заливкой снизу.
class _Circle extends StatelessWidget {
  const _Circle({required this.fill, required this.index});

  final CategoryFill fill;
  final int index;

  static const double _size = 62;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final Color color = skin.categoryColor(
      fill.category.colorValue,
      fallback: skin.muted,
    );
    return ClipOval(
      child: SizedBox.square(
        dimension: _size,
        child: ColoredBox(
          color: color.withValues(alpha: 0.16),
          child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              _Fill(ratio: fill.ratio, index: index, color: color),
              Icon(
                CategoryVisuals.iconFromCodePoint(fill.category.iconCodePoint),
                size: 26,
                color: skin.ink,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Заливка снизу до [ratio] (не выше края), «лесенкой» по [index].
class _Fill extends StatelessWidget {
  const _Fill({required this.ratio, required this.index, required this.color});

  final double ratio;
  final int index;
  final Color color;

  static const Duration _step = Duration(milliseconds: 80);

  @override
  Widget build(BuildContext context) {
    final Duration delay = _step * index;
    final Duration total = AppMotion.of(context, AppMotion.draw + delay);
    final double start = total == Duration.zero
        ? 0
        : delay.inMicroseconds / total.inMicroseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: ratio.clamp(0, 1)),
      duration: total,
      curve: Interval(start, 1, curve: AppMotion.emphasized),
      builder: (BuildContext context, double v, Widget? _) => Align(
        alignment: Alignment.bottomCenter,
        child: FractionallySizedBox(
          heightFactor: v,
          widthFactor: 1,
          child: ColoredBox(color: color.withValues(alpha: 0.7)),
        ),
      ),
    );
  }
}
