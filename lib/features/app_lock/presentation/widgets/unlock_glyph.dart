import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../domain/device_authenticator.dart';
import 'unlock_kind_icon.dart';

/// Крупный значок проверки в рамке акцента; пока идёт проверка, рамка
/// «дышит», а по значку бежит линия сканера.
class UnlockGlyph extends StatefulWidget {
  const UnlockGlyph({super.key, required this.kind, required this.active});

  final DeviceUnlockKind kind;
  final bool active;

  @override
  State<UnlockGlyph> createState() => _UnlockGlyphState();
}

class _UnlockGlyphState extends State<UnlockGlyph>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(UnlockGlyph oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  /// Анимация — только во время проверки (иначе экран неподвижен).
  void _sync() {
    if (widget.active && !_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    } else if (!widget.active && _pulse.isAnimating) {
      _pulse
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return AnimatedBuilder(
      animation: _pulse,
      builder: (BuildContext context, Widget? icon) {
        final double t = Curves.easeInOut.transform(_pulse.value);
        return Container(
          width: 102,
          height: 102,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: skin.accent.withValues(alpha: 0.35 + 0.65 * (1 - t)),
              width: 2,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              icon!,
              if (widget.active)
                Align(
                  alignment: Alignment(0, -0.6 + 1.2 * t),
                  child: Container(
                    width: 62,
                    height: 2,
                    decoration: BoxDecoration(
                      color: skin.accent,
                      borderRadius: BorderRadius.circular(2),
                      boxShadow: <BoxShadow>[
                        BoxShadow(color: skin.accent, blurRadius: 12),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
      child: UnlockKindIcon(
        kind: widget.kind,
        size: 70,
        color: skin.accent,
        strokeWidth: 1.4,
      ),
    );
  }
}
