import 'package:flutter/material.dart';

import '../../../../core/theme/app_motion.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../transactions/domain/transaction_list_item.dart';
import 'payment_card_parts.dart';

/// Карточка новой оплаты: продавец и сумма, источник и время, чипы
/// категорий и подтверждение. При подтверждении схлопывается (250 мс).
class PaymentCard extends StatefulWidget {
  const PaymentCard({
    super.key,
    required this.draft,
    required this.chips,
    required this.onSelect,
    required this.onMore,
    required this.onConfirm,
    required this.onDiscard,
    this.onOpen,
    this.selectedId,
  });

  final TransactionListItem draft;

  /// Быстрые категории (подсказанная первой).
  final List<ChipCategory> chips;
  final int? selectedId;
  final ValueChanged<int> onSelect;
  final VoidCallback onMore;

  /// `false` — подтвердить не удалось, карточка разворачивается обратно.
  final Future<bool> Function() onConfirm;
  final Future<void> Function() onDiscard;

  /// Тап по продавцу и сумме — открыть оплату целиком (правка).
  final VoidCallback? onOpen;

  @override
  State<PaymentCard> createState() => _PaymentCardState();
}

class _PaymentCardState extends State<PaymentCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _visible = AnimationController(
    vsync: this,
    duration: AppMotion.medium,
    value: 1,
  );
  bool _busy = false;

  bool get _canConfirm =>
      !_busy && (widget.selectedId ?? widget.draft.categoryId) != null;

  Future<void> _confirm() async {
    setState(() => _busy = true);
    _visible.duration = AppMotion.of(context, AppMotion.medium);
    await _visible.reverse();
    final bool done = await widget.onConfirm();
    if (!mounted || done) return;
    setState(() => _busy = false);
    await _visible.forward();
  }

  @override
  void dispose() {
    _visible.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final CurvedAnimation curve = CurvedAnimation(
      parent: _visible,
      curve: AppMotion.standard,
    );
    return SizeTransition(
      sizeFactor: curve,
      child: FadeTransition(
        opacity: curve,
        child: Dismissible(
          key: ValueKey<int>(widget.draft.id),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            margin: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: scheme.errorContainer,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(Icons.delete, color: scheme.onErrorContainer),
          ),
          confirmDismiss: (_) async {
            await widget.onDiscard();
            return true;
          },
          child: _body(context),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            InkWell(
              onTap: widget.onOpen,
              borderRadius: BorderRadius.circular(8),
              child: PaymentHeader(draft: widget.draft),
            ),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Expanded(
                  child: CategoryChipsRow(
                    chips: widget.chips,
                    suggestedId: widget.draft.categoryId,
                    selectedId: widget.selectedId,
                    onSelect: widget.onSelect,
                    onMore: widget.onMore,
                  ),
                ),
                const SizedBox(width: 6),
                ConfirmButton(
                  tooltip: l.acConfirm,
                  onPressed: _canConfirm ? _confirm : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
