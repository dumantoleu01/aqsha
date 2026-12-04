import 'package:flutter/material.dart';

import '../theme/skin_context.dart';

/// Пусто: крупный приглушённый значок и подсказка под ним.
class EmptyHint extends StatelessWidget {
  const EmptyHint({
    super.key,
    required this.icon,
    required this.text,
    this.padding = const EdgeInsets.fromLTRB(32, 64, 32, 0),
  });

  final IconData icon;
  final String text;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final Color muted = context.skin.muted;
    return Padding(
      padding: padding,
      child: Column(
        children: <Widget>[
          Icon(icon, size: 44, color: muted),
          const SizedBox(height: 12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: muted),
          ),
        ],
      ),
    );
  }
}
