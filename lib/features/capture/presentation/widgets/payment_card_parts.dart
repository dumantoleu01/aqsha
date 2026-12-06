import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/category_visuals.dart';
import '../../../../core/ui/pill_label.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../transactions/domain/transaction_list_item.dart';
import '../../domain/payment_origin.dart';
import '../../domain/save_captured_payment.dart';
import 'capture_labels.dart';
import 'quick_category_chip.dart';

/// Категория для чипа — уже с подписью на языке интерфейса.
typedef ChipCategory = ({
  int id,
  String name,
  int? iconCodePoint,
  int? colorValue,
});

/// Первая строка — продавец и сумма; вторая — бейдж источника, счёт и время.
class PaymentHeader extends StatelessWidget {
  const PaymentHeader({super.key, required this.draft});

  final TransactionListItem draft;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Text(
                draft.merchant ?? draft.note ?? '—',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(width: 8),
            _amount(context),
          ],
        ),
        const SizedBox(height: 3),
        _meta(context),
      ],
    );
  }

  /// Сумма со знаком; «уточнить сумму», если «Кошелёк» её не передал.
  Widget _amount(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final bool noAmount = draft.note == SaveCapturedPayment.missingAmountNote;
    return Text(
      noAmount
          ? l.npMissingAmount
          : '${draft.isExpense ? '− ' : '+ '}${draft.amount.format()}',
      style: context.skin.amount(
        Theme.of(context).textTheme.titleSmall!.copyWith(
          fontWeight: FontWeight.w800,
          color: noAmount ? Theme.of(context).colorScheme.error : null,
        ),
      ),
    );
  }

  /// Бейдж источника, счёт и время.
  Widget _meta(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String? badge = paymentOriginLabel(
      AppLocalizations.of(context),
      PaymentOrigin.of(
        source: draft.source,
        merchant: draft.merchant,
        note: draft.note,
        accountName: draft.accountName,
      ),
    );
    return Row(
      children: <Widget>[
        if (badge != null) ...<Widget>[
          PillLabel(
            text: badge,
            background: scheme.surfaceContainerHigh,
            foreground: scheme.onSurfaceVariant,
          ),
          const SizedBox(width: 6),
        ],
        Flexible(
          child: Text(
            '${draft.accountName} · ${formatPaymentTime(context, draft.date)}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

/// Быстрые чипы + «Ещё»; прокручиваются, если не влезают.
class CategoryChipsRow extends StatelessWidget {
  const CategoryChipsRow({
    super.key,
    required this.chips,
    required this.suggestedId,
    required this.selectedId,
    required this.onSelect,
    required this.onMore,
  });

  final List<ChipCategory> chips;
  final int? suggestedId;
  final int? selectedId;
  final ValueChanged<int> onSelect;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: <Widget>[
          for (final ChipCategory c in chips) ...<Widget>[
            QuickCategoryChip(
              label: c.name,
              icon: CategoryVisuals.iconFromCodePoint(c.iconCodePoint),
              colorValue: c.colorValue,
              suggested: c.id == suggestedId,
              selected: c.id == selectedId,
              onTap: () => onSelect(c.id),
            ),
            const SizedBox(width: 6),
          ],
          QuickCategoryChip(
            label: l.npMore,
            icon: Icons.more_horiz,
            onTap: onMore,
          ),
        ],
      ),
    );
  }
}

/// Квадратная кнопка-галочка (радиус 12) с «нажатием» при тапе.
class ConfirmButton extends StatelessWidget {
  const ConfirmButton({super.key, required this.tooltip, this.onPressed});

  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: const Icon(Icons.check_rounded, size: 20),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(34),
        minimumSize: const Size.square(34),
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
