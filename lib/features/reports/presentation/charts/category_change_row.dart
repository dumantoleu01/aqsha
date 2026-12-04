import 'package:flutter/material.dart';

import '../../../../core/enums.dart';
import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/presentation/widgets/category_avatar.dart';
import '../../domain/period_comparison.dart';

/// «Что изменилось»: значок, имя, «▲ + 12 300 ₸»; ниже — «16 600 → 28 900 ₸»
/// и «+74%». Рост расходов (и падение доходов) — цветом ошибки.
class CategoryChangeRow extends StatelessWidget {
  const CategoryChangeRow({
    super.key,
    required this.change,
    required this.kind,
  });

  final CategoryChange change;
  final EntryType kind;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final String lang = Localizations.localeOf(context).languageCode;
    final bool up = change.deltaMinor > 0;
    final bool bad = up == (kind == EntryType.expense);
    final Color color = bad ? skin.error : skin.income;
    final int? percent = change.percent;
    final TextStyle muted = skin
        .amount(text.labelMedium!)
        .copyWith(color: skin.muted, fontWeight: FontWeight.w600);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Row(
        children: <Widget>[
          CategoryAvatar(
            iconCodePoint: change.iconCodePoint,
            colorValue: change.colorValue,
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
                        change.name(lang) ?? l.chartsNoCategory,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyMedium?.copyWith(
                          color: skin.ink,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(
                      up
                          ? Icons.arrow_drop_up_rounded
                          : Icons.arrow_drop_down_rounded,
                      color: color,
                      size: 20,
                    ),
                    Text(
                      Money(change.deltaMinor).formatSigned(),
                      style: skin.amount(
                        text.bodyMedium!.copyWith(
                          color: color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: <Widget>[
                    // «→» — значком: глифа нет во многих шрифтах.
                    Text(Money(change.previousMinor).format(), style: muted),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: 13,
                        color: skin.muted,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        Money(change.currentMinor).format(),
                        style: muted,
                      ),
                    ),
                    if (percent != null)
                      Text('${up ? '+' : '−'}$percent%', style: muted),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
