import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/share_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../../dashboard/domain/category_spending.dart';
import 'breakdown_colors.dart';

/// Строка рейтинга: значок, имя, сумма; ниже — полоса от самой крупной
/// категории и доля в процентах. Тап — записи категории за период.
class CategoryRankRow extends StatelessWidget {
  const CategoryRankRow({
    super.key,
    required this.category,
    required this.share,
    required this.percent,
    required this.onTap,
  });

  final CategorySpending category;

  /// Длина полосы от самой крупной категории, 0…1.
  final double share;
  final int percent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final String lang = Localizations.localeOf(context).languageCode;
    final String name =
        (lang == 'kk' ? category.nameKk : category.nameRu) ??
        l.chartsNoCategory;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        child: Row(
          children: <Widget>[
            CategoryAvatar(
              iconCodePoint: category.iconCodePoint,
              colorValue: category.colorValue,
              size: 34,
              fallback: skin.muted,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.bodyMedium?.copyWith(
                            color: skin.ink,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        Money(category.totalMinor).format(),
                        style: skin.amount(
                          text.bodyMedium!.copyWith(
                            color: skin.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: ShareBar(
                          share: share,
                          thickness: 5,
                          color: spendingColor(skin, category),
                        ),
                      ),
                      SizedBox(
                        width: 40,
                        child: Text(
                          '$percent%',
                          textAlign: TextAlign.right,
                          style: skin.amount(
                            text.labelSmall!.copyWith(
                              color: skin.muted,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
