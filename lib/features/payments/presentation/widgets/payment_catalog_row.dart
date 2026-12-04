import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/domain/category.dart';
import '../../domain/payment_timeline.dart';
import '../payment_labels.dart';
import 'installment_pins.dart';
import 'payment_avatar.dart';

/// Строка «Все платежи» и «Архив»: значок, название и сумма, «Рассрочка ·
/// каждое 20-е» (или «погашено»), у рассрочки — черточки «6 из 12». Тап —
/// правка.
class PaymentCatalogRow extends StatelessWidget {
  const PaymentCatalogRow({
    super.key,
    required this.timeline,
    required this.category,
    required this.onTap,
  });

  final PaymentTimeline timeline;
  final Category? category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final String lang = Localizations.localeOf(context).languageCode;
    final TextTheme text = Theme.of(context).textTheme;
    final int? total = timeline.payment.totalCount;
    final bool archived = timeline.payment.isArchived;
    final String kind = paymentKindLabel(l, timeline.payment.kind);
    final String when = timeline.isFinished
        ? l.payFinished
        : scheduleLabel(l, timeline.payment.schedule, lang);
    return Opacity(
      opacity: archived ? 0.6 : 1,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Row(
            children: <Widget>[
              PaymentAvatar(
                payment: timeline.payment,
                category: category,
                size: 34,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _TitleRow(timeline: timeline),
                    const SizedBox(height: 2),
                    Text(
                      '$kind · $when',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.labelMedium?.copyWith(color: skin.muted),
                    ),
                    if (total != null && !timeline.isFinished && !archived)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: InstallmentPins(
                          paid: timeline.paidCount,
                          total: total,
                          color: skin.categoryColor(
                            category?.colorValue,
                            fallback: skin.accent,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Название и сумма платежа.
class _TitleRow extends StatelessWidget {
  const _TitleRow({required this.timeline});

  final PaymentTimeline timeline;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            timeline.payment.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.bodyMedium?.copyWith(
              color: skin.ink,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          timeline.payment.amount.format(),
          style: skin.amount(
            text.bodyMedium!.copyWith(
              color: skin.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
