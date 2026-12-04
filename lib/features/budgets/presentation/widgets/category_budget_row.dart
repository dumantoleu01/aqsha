import 'package:flutter/material.dart';

import '../../../../core/enums.dart';
import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/enum_labels.dart';
import '../../../../core/ui/share_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../domain/budget_progress.dart';

/// Бюджет категории: значок, имя, «64 200 / 90 000», полоса с риской темпа
/// и «осталось N» или «превышен на N». Свайп влево — удалить.
class CategoryBudgetRow extends StatelessWidget {
  const CategoryBudgetRow({
    super.key,
    required this.budget,
    required this.today,
    required this.onDelete,
  });

  final BudgetProgress budget;
  final DateTime today;
  final Future<void> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final String lang = Localizations.localeOf(context).languageCode;
    final TextTheme text = Theme.of(context).textTheme;
    final Color color = budget.isOver
        ? skin.error
        : skin.categoryColor(budget.colorValue, fallback: skin.accent);
    final String name = budget.period == BudgetPeriod.week
        ? '${budget.categoryName(lang)} · ${budgetPeriodLabel(l, budget.period)}'
        : budget.categoryName(lang);
    return Dismissible(
      key: ValueKey<int>(budget.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        color: skin.error.withValues(alpha: 0.15),
        padding: const EdgeInsets.only(right: 20),
        child: Icon(Icons.delete_outline_rounded, color: skin.error),
      ),
      confirmDismiss: (_) async {
        await onDelete();
        return true;
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        child: Row(
          children: <Widget>[
            CategoryAvatar(
              iconCodePoint: budget.iconCodePoint,
              colorValue: budget.colorValue,
              size: 34,
              fallback: skin.accent,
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
                      _SpentOfLimit(budget: budget),
                    ],
                  ),
                  const SizedBox(height: 7),
                  ShareBar(
                    share: budget.ratio,
                    marker: budget.paceShare(today),
                    color: color,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    budget.isOver
                        ? l.budOverBy(
                            Money(
                              budget.spentMinor - budget.limitMinor,
                            ).format(),
                          )
                        : l.budRemaining(budget.remaining.format()),
                    style: text.labelMedium?.copyWith(
                      color: budget.isOver ? skin.error : skin.muted,
                      fontWeight: budget.isOver ? FontWeight.w700 : null,
                    ),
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

/// «64 200 / 90 000»: потрачено (сверх лимита — цветом ошибки) и лимит.
class _SpentOfLimit extends StatelessWidget {
  const _SpentOfLimit({required this.budget});

  final BudgetProgress budget;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextStyle base = skin.amount(
      Theme.of(
        context,
      ).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w600),
    );
    return Text.rich(
      TextSpan(
        children: <InlineSpan>[
          TextSpan(
            text: budget.spent.format(),
            style: base.copyWith(color: budget.isOver ? skin.error : skin.ink),
          ),
          TextSpan(
            text: ' / ${budget.limit.format()}',
            style: base.copyWith(color: skin.muted),
          ),
        ],
      ),
    );
  }
}
