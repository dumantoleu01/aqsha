import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/transaction_input.dart';
import '../cubit/transaction_form_cubit.dart';
import '../cubit/transaction_form_state.dart';
import 'bulk_actions.dart' show confirmDelete;
import 'category_tiles.dart';
import 'transaction_form_rows.dart';
import 'transfer_accounts_card.dart';

/// Форма операции: тип, сумма, категория плитками (или счета перевода),
/// счёт, дата, заметка; «Сохранить» и у правки — «Удалить операцию».
class TransactionFormBody extends StatefulWidget {
  const TransactionFormBody({super.key, required this.initial});

  /// Первое готовое состояние — из него заполняются поля ввода.
  final TransactionFormReady initial;

  @override
  State<TransactionFormBody> createState() => _TransactionFormBodyState();
}

class _TransactionFormBodyState extends State<TransactionFormBody> {
  late final TextEditingController _amount = TextEditingController(
    text: widget.initial.input.amountMinor > 0
        ? Money(widget.initial.input.amountMinor).inputText
        : '',
  );
  late final TextEditingController _note = TextEditingController(
    text: widget.initial.input.note ?? '',
  );

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TransactionFormCubit cubit = context.read<TransactionFormCubit>();
    final TransactionFormReady state = context.select(
      (TransactionFormCubit c) => c.state is TransactionFormReady
          ? c.state as TransactionFormReady
          : widget.initial,
    );
    final TransactionInput input = state.input;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: <Widget>[
        TransactionTypeAndAmount(
          state: state,
          amount: _amount,
          onType: cubit.setType,
          onAmount: cubit.setAmountText,
        ),
        if (input.isTransfer) ...<Widget>[
          TransferAccountsCard(state: state, cubit: cubit),
          _TransferHint(text: l.txTransferHint),
        ] else ...<Widget>[
          FormSectionLabel(l.fieldCategory),
          CategoryTiles(
            categories: state.categoriesOfType,
            selectedId: input.categoryId,
            onPick: cubit.setCategory,
          ),
        ],
        TransactionFormRows(state: state, cubit: cubit, note: _note),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: state.saving
              ? null
              : () => cubit.save(amountText: _amount.text, note: _note.text),
          icon: const Icon(Icons.check),
          label: Text(l.save),
        ),
        if (state.isEditing) ...<Widget>[
          const SizedBox(height: 10),
          _DeleteButton(onConfirmed: cubit.delete),
        ],
      ],
    );
  }
}

class _TransferHint extends StatelessWidget {
  const _TransferHint({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.skin.accent.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(context.skin.cardRadius - 4),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.info_outline, size: 18, color: context.skin.accent),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}

/// «Удалить операцию» — с подтверждением.
class _DeleteButton extends StatelessWidget {
  const _DeleteButton({required this.onConfirmed});

  final Future<void> Function() onConfirmed;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final Color error = context.skin.error;
    return TextButton.icon(
      style: TextButton.styleFrom(
        foregroundColor: error,
        backgroundColor: error.withValues(alpha: 0.12),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.skin.controlRadius),
        ),
      ),
      onPressed: () async {
        if (await confirmDelete(context, l.txDeleteTitle)) await onConfirmed();
      },
      icon: const Icon(Icons.delete_outline),
      label: Text(l.txDeleteButton),
    );
  }
}
