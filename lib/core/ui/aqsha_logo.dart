import 'package:flutter/material.dart';

import '../theme/app_skin.dart';
import '../theme/skin_context.dart';
import '../theme/skin_tokens.dart';

/// Знак Aqsha: «₸» на плашке акцента; у «Дала» — круг.
class AqshaLogo extends StatelessWidget {
  const AqshaLogo({super.key, this.size = 64});

  final double size;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: skin.accent,
        shape: skin.skin == AppSkin.dala ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: skin.skin == AppSkin.dala
            ? null
            : BorderRadius.circular(size * 0.31),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: skin.accent.withValues(alpha: 0.45),
            blurRadius: 30,
            offset: const Offset(0, 16),
            spreadRadius: -14,
          ),
        ],
      ),
      child: Text(
        '₸',
        style: skin.display(
          TextStyle(
            color: skin.onAccent,
            fontSize: size / 2,
            fontWeight: FontWeight.w800,
            height: 1,
          ),
        ),
      ),
    );
  }
}
