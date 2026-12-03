import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../core/ui/pill_label.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/domain/category.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../domain/merchant_display_name.dart';
import '../../domain/merchant_rule.dart';

/// Строка «место → категория» со счётчиком. Новое правило въезжает сверху
/// с подсветкой, которая затем гаснет.
class MerchantRuleTile extends StatelessWidget {
  const MerchantRuleTile({
    super.key,
    required this.rule,
    required this.category,
    required this.isFresh,
    required this.onTap,
  });

  final MerchantRule rule;

  /// `null` — категория архивирована.
  final Category? category;
  final bool isFresh;
  final VoidCallback onTap;

  /// Сколько держится подсветка нового правила.
  static const Duration highlight = Duration(milliseconds: 2400);

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color glow = scheme.primaryContainer.withValues(alpha: 0.7);
    if (!isFresh) return _tile(context, Colors.transparent);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: AppMotion.of(context, highlight),
      builder: (BuildContext context, double t, _) {
        final double enter = AppMotion.emphasized.transform(
          (t * highlight.inMilliseconds / AppMotion.long.inMilliseconds).clamp(
            0,
            1,
          ),
        );
        final double fade = const Interval(0.7, 1).transform(t);
        return Opacity(
          opacity: enter,
          child: Transform.translate(
            offset: Offset(0, -12 * (1 - enter)),
            child: _tile(context, Color.lerp(glow, Colors.transparent, fade)!),
          ),
        );
      },
    );
  }

  Widget _tile(BuildContext context, Color background) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String lang = Localizations.localeOf(context).languageCode;
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(12),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        leading: CategoryAvatar(
          iconCodePoint: category?.iconCodePoint,
          colorValue: category?.colorValue,
        ),
        title: Text(
          merchantDisplayName(rule.key),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text('→ ${category?.localizedName(lang) ?? l.mpNoCategory}'),
        trailing: PillLabel(
          text: isFresh ? l.mpNew : l.mpHits(rule.hits),
          background: isFresh ? scheme.primary : scheme.surfaceContainerHigh,
          foreground: isFresh ? scheme.onPrimary : scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
