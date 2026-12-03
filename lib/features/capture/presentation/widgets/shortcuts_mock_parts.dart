import 'package:flutter/material.dart';

import '../../../../core/ui/pill_label.dart';

/// Строка списка «Команд»: подпись, иконка в цветном квадрате, метка версии.
typedef MockRowData = ({
  String label,
  IconData icon,
  Color bg,
  Color fg,
  String? tag,
});

/// Список строк с «пальцем» над строкой [highlighted].
class MockRowList extends StatelessWidget {
  const MockRowList({
    super.key,
    required this.rows,
    required this.highlighted,
    required this.loop,
  });

  final List<MockRowData> rows;
  final int highlighted;
  final Animation<double> loop;

  static const double rowHeight = 44;
  static const double fingerSize = 38;

  // Ключевые кадры цикла — те же доли, что в макете (CSS @keyframes finger/hit).
  static final Animatable<double> _opacity =
      TweenSequence<double>(<TweenSequenceItem<double>>[
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 0, end: 1),
          weight: 18,
        ),
        TweenSequenceItem<double>(tween: ConstantTween<double>(1), weight: 48),
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 1, end: 0),
          weight: 19,
        ),
        TweenSequenceItem<double>(tween: ConstantTween<double>(0), weight: 15),
      ]);
  static final Animatable<Offset> _offset =
      TweenSequence<Offset>(<TweenSequenceItem<Offset>>[
        TweenSequenceItem<Offset>(
          tween: Tween<Offset>(
            begin: const Offset(30, 40),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOut)),
          weight: 45,
        ),
        TweenSequenceItem<Offset>(
          tween: ConstantTween<Offset>(Offset.zero),
          weight: 55,
        ),
      ]);
  static final Animatable<double> _scale = TweenSequence<double>(
    <TweenSequenceItem<double>>[
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 1.2, end: 1),
        weight: 45,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 1, end: 0.78),
        weight: 10,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 0.78, end: 1),
        weight: 11,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 1, end: 1.1),
        weight: 19,
      ),
      TweenSequenceItem<double>(tween: ConstantTween<double>(1.1), weight: 15),
    ],
  );
  static final Animatable<double> _hit =
      TweenSequence<double>(<TweenSequenceItem<double>>[
        TweenSequenceItem<double>(tween: ConstantTween<double>(0), weight: 52),
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 0, end: 1),
          weight: 6,
        ),
        TweenSequenceItem<double>(tween: ConstantTween<double>(1), weight: 14),
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 1, end: 0),
          weight: 10,
        ),
        TweenSequenceItem<double>(tween: ConstantTween<double>(0), weight: 18),
      ]);

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: ColoredBox(
        color: scheme.surface,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints box) =>
              AnimatedBuilder(
                animation: loop,
                builder: (BuildContext context, _) => Stack(
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        for (int i = 0; i < rows.length; i++)
                          _MockRow(
                            data: rows[i],
                            divider: i > 0,
                            hit: i == highlighted ? _hit.evaluate(loop) : 0,
                          ),
                      ],
                    ),
                    _finger(scheme, box.maxWidth),
                  ],
                ),
              ),
        ),
      ),
    );
  }

  Widget _finger(ColorScheme scheme, double width) {
    final Offset shift = _offset.evaluate(loop);
    return Positioned(
      left: width * 0.45 + shift.dx,
      top: rowHeight * highlighted + (rowHeight - fingerSize) / 2 + shift.dy,
      child: IgnorePointer(
        child: Opacity(
          opacity: _opacity.evaluate(loop),
          child: Transform.scale(
            scale: _scale.evaluate(loop),
            child: Container(
              width: fingerSize,
              height: fingerSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.primary.withValues(alpha: 0.28),
                border: Border.all(
                  color: scheme.primary.withValues(alpha: 0.85),
                  width: 2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MockRow extends StatelessWidget {
  const _MockRow({
    required this.data,
    required this.divider,
    required this.hit,
  });

  final MockRowData data;
  final bool divider;

  /// 0..1 — насколько подсвечена строка в момент «нажатия».
  final double hit;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      height: MockRowList.rowHeight,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.18 * hit),
        border: divider
            ? Border(
                top: BorderSide(
                  color: scheme.outlineVariant.withValues(alpha: 0.6),
                ),
              )
            : null,
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: data.bg,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Icon(data.icon, size: 15, color: data.fg),
          ),
          const SizedBox(width: 10),
          Text(data.label, style: Theme.of(context).textTheme.bodyMedium),
          if (data.tag != null) ...<Widget>[
            const SizedBox(width: 6),
            PillLabel(
              text: data.tag!,
              background: scheme.tertiaryContainer,
              foreground: scheme.onTertiaryContainer,
            ),
          ],
          const Spacer(),
          Icon(Icons.chevron_right, size: 18, color: scheme.onSurfaceVariant),
        ],
      ),
    );
  }
}
