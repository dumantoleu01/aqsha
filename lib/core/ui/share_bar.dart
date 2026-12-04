import 'package:flutter/material.dart';

import '../theme/skin_context.dart';
import '../theme/skin_tokens.dart';

/// Полоса доли: дорожка и заливка [color] на [share] (0…1); [marker] —
/// риска темпа поперёк полосы (тоже доля), `null` — без неё.
class ShareBar extends StatelessWidget {
  const ShareBar({
    super.key,
    required this.share,
    required this.color,
    this.marker,
    this.thickness = 6,
  });

  final double share;
  final Color color;
  final double? marker;
  final double thickness;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final double? marker = this.marker;
    final BorderRadius radius = BorderRadius.circular(thickness / 2);
    return SizedBox(
      height: marker == null ? thickness : thickness * 2,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints box) => Stack(
          alignment: Alignment.centerLeft,
          children: <Widget>[
            Container(
              height: thickness,
              decoration: BoxDecoration(
                color: skin.surface2,
                borderRadius: radius,
              ),
            ),
            Container(
              height: thickness,
              width: box.maxWidth * share.clamp(0, 1),
              decoration: BoxDecoration(color: color, borderRadius: radius),
            ),
            if (marker != null)
              Positioned(
                left: (box.maxWidth * marker.clamp(0, 1) - 1).clamp(
                  0,
                  box.maxWidth - 2,
                ),
                top: 0,
                bottom: 0,
                child: Container(width: 2, color: skin.ink),
              ),
          ],
        ),
      ),
    );
  }
}
