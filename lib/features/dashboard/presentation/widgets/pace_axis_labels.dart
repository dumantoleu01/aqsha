import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';

/// Подписи под графиком темпа: начало месяца слева, конец справа,
/// «сегодня» — под точкой сегодняшнего дня, но не наезжая на края.
class PaceAxisLabels extends StatelessWidget {
  const PaceAxisLabels({
    super.key,
    required this.start,
    required this.today,
    required this.end,
    required this.todayFraction,
  });

  final String start;
  final String today;
  final String end;

  /// Где по ширине сегодня, 0…1.
  final double todayFraction;

  @override
  Widget build(BuildContext context) {
    final TextStyle? style = Theme.of(context).textTheme.labelMedium?.copyWith(
      color: context.skin.muted,
      fontWeight: FontWeight.w600,
    );
    return CustomMultiChildLayout(
      delegate: _AxisLayout(todayFraction),
      children: <Widget>[
        for (final (_Slot slot, String text) in <(_Slot, String)>[
          (_Slot.start, start),
          (_Slot.today, today),
          (_Slot.end, end),
        ])
          LayoutId(
            id: slot,
            child: Text(text, style: style, maxLines: 1),
          ),
      ],
    );
  }
}

enum _Slot { start, today, end }

class _AxisLayout extends MultiChildLayoutDelegate {
  _AxisLayout(this.todayFraction);

  final double todayFraction;

  /// Зазор между подписями.
  static const double _gap = 8;

  @override
  Size getSize(BoxConstraints constraints) => Size(constraints.maxWidth, 18);

  @override
  void performLayout(Size size) {
    final BoxConstraints loose = BoxConstraints.loose(size);
    final Size start = layoutChild(_Slot.start, loose);
    final Size end = layoutChild(_Slot.end, loose);
    final Size today = layoutChild(_Slot.today, loose);
    positionChild(_Slot.start, Offset.zero);
    positionChild(_Slot.end, Offset(size.width - end.width, 0));

    final double min = start.width + _gap;
    final double max = size.width - end.width - _gap - today.width;
    final double centered = size.width * todayFraction - today.width / 2;
    // На очень узком экране места нет — тогда сразу за началом.
    positionChild(
      _Slot.today,
      Offset(centered.clamp(min, max < min ? min : max), 0),
    );
  }

  @override
  bool shouldRelayout(_AxisLayout old) => old.todayFraction != todayFraction;
}
