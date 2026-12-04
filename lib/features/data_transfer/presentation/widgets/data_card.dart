import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';

/// Карточка экрана «Данные»: значок на подложке акцента, название и
/// подпись; ниже — [child] (кнопки, файл, колонки). С [onTap] — шеврон.
class DataCard extends StatelessWidget {
  const DataCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.child,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final Widget? below = child;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: <Widget>[
                  _IconTile(icon: icon),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          title,
                          style: text.titleSmall?.copyWith(
                            color: skin.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: text.bodySmall?.copyWith(color: skin.muted),
                        ),
                      ],
                    ),
                  ),
                  if (onTap != null)
                    Icon(Icons.chevron_right, size: 20, color: skin.muted),
                ],
              ),
              if (below != null) ...<Widget>[const SizedBox(height: 12), below],
            ],
          ),
        ),
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final BorderRadius? radius = skin.iconBorderRadius(36);
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: skin.accent.withValues(alpha: 0.14),
        borderRadius: radius,
        shape: radius == null ? BoxShape.circle : BoxShape.rectangle,
      ),
      child: Icon(icon, size: 20, color: skin.accent),
    );
  }
}
