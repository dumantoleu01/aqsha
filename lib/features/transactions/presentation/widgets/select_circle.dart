import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// Кружок выбора в режиме выделения: пустой — тонкая рамка, выбранный —
/// заливка акцентом с галочкой.
class SelectCircle extends StatelessWidget {
  const SelectCircle({super.key, required this.selected, this.size = 22});

  final bool selected;
  final double size;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return AnimatedContainer(
      duration: AppMotion.of(context, AppMotion.short),
      curve: AppMotion.standard,
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? skin.accent : Colors.transparent,
        border: Border.all(
          color: selected ? skin.accent : skin.muted.withValues(alpha: 0.7),
          width: 1.7,
        ),
      ),
      child: selected
          ? Icon(Icons.check, size: size * 0.64, color: skin.onAccent)
          : null,
    );
  }
}
