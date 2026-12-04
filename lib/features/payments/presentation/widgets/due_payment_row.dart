import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../categories/domain/category.dart';
import '../../domain/due_payment.dart';
import '../../domain/due_status.dart';
import '../payment_labels.dart';
import 'installment_pins.dart';
import 'match_hint.dart';
import 'payment_avatar.dart';

/// Строка платежа по дате: значок, название и сумма; «20 дек. · 7-й из 12
/// · через 8 дней» (статус — своим цветом); у рассрочки — черточки
/// «6 из 12». С [onPay] — кнопка «Оплатить», с [onConfirmMatch] —
/// подсказка «Это она?».
class DuePaymentRow extends StatelessWidget {
  const DuePaymentRow({
    super.key,
    required this.item,
    required this.today,
    required this.category,
    this.onTap,
    this.onPay,
    this.onConfirmMatch,
    this.pins = true,
  });

  final DuePayment item;
  final DateTime today;
  final Category? category;
  final VoidCallback? onTap;
  final VoidCallback? onPay;
  final VoidCallback? onConfirmMatch;

  /// Показывать прогресс рассрочки.
  final bool pins;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final int? total = item.payment.totalCount;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            PaymentAvatar(payment: item.payment, category: category, size: 34),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          item.payment.name,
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
                        item.payment.amount.format(),
                        style: skin.amount(
                          text.bodyMedium!.copyWith(
                            color: skin.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  _StatusLine(item: item, today: today, onPay: onPay),
                  if (pins && total != null) ...<Widget>[
                    const SizedBox(height: 6),
                    InstallmentPins(
                      paid: item.timeline.paidCount,
                      total: total,
                      color: skin.categoryColor(
                        category?.colorValue,
                        fallback: skin.accent,
                      ),
                    ),
                  ],
                  if (item.match case final m? when onConfirmMatch != null)
                    MatchHint(match: m, onConfirm: onConfirmMatch!),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// «20 дек. · 7-й из 12 · через 8 дней» и кнопка «Оплатить».
class _StatusLine extends StatelessWidget {
  const _StatusLine({required this.item, required this.today, this.onPay});

  final DuePayment item;
  final DateTime today;
  final VoidCallback? onPay;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final String lang = Localizations.localeOf(context).languageCode;
    final DueStatus status = DueStatus.of(item.due, today);
    final TextStyle? base = Theme.of(
      context,
    ).textTheme.labelMedium?.copyWith(color: skin.muted);
    return Row(
      children: <Widget>[
        Expanded(
          child: Text.rich(
            TextSpan(
              children: <InlineSpan>[
                TextSpan(
                  text: '${dueDateLabel(l, item.due, item.timeline, lang)} · ',
                ),
                TextSpan(
                  text: dueStatusLabel(l, status),
                  style: TextStyle(
                    color: dueStatusColor(skin, status),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            maxLines: 2,
            style: base,
          ),
        ),
        if (onPay != null && !item.due.isPaid)
          FilledButton.tonal(
            onPressed: onPay,
            style: FilledButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              minimumSize: const Size(0, 30),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(l.payPay),
          ),
      ],
    );
  }
}
