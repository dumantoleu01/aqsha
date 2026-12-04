import 'package:flutter/material.dart';

import '../../../../core/enums.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/presentation/widgets/account_picker_sheet.dart';
import '../../../capture/domain/payment_origin.dart';
import '../../../capture/presentation/widgets/capture_labels.dart';
import '../../domain/transaction.dart';
import '../../domain/transaction_input.dart';
import '../cubit/transaction_form_cubit.dart';
import '../cubit/transaction_form_state.dart';
import 'amount_hero.dart';
import 'entry_type_switch.dart';

/// Тип и крупная сумма; у правки автозаписи — «место · источник ·
/// записано автоматически».
class TransactionTypeAndAmount extends StatelessWidget {
  const TransactionTypeAndAmount({
    super.key,
    required this.state,
    required this.amount,
    required this.onType,
    required this.onAmount,
  });

  final TransactionFormReady state;
  final TextEditingController amount;
  final ValueChanged<EntryType> onType;
  final ValueChanged<String> onAmount;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        EntryTypeSwitch(value: state.input.type, onChanged: onType),
        const SizedBox(height: 8),
        AmountHero(
          controller: amount,
          onChanged: onAmount,
          autofocus: !state.isEditing,
          errorText: state.error == TransactionInputError.amount
              ? l.txEnterAmount
              : null,
          subtitle: _subtitle(l, state.original),
        ),
      ],
    );
  }

  static String? _subtitle(AppLocalizations l, Transaction? t) {
    if (t == null) return null;
    final String? origin = paymentOriginLabel(
      l,
      PaymentOrigin.of(source: t.source, merchant: t.merchant, note: t.note),
    );
    final List<String> parts = <String>[
      ?t.merchant,
      ?origin,
      if (origin != null) l.txAutoRecorded,
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }
}

/// Счёт (у перевода — в карточке перевода), дата и заметка.
class TransactionFormRows extends StatelessWidget {
  const TransactionFormRows({
    super.key,
    required this.state,
    required this.cubit,
    required this.note,
  });

  final TransactionFormReady state;
  final TransactionFormCubit cubit;
  final TextEditingController note;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final TransactionInput input = state.input;
    final Account? account = state.accounts
        .where((Account a) => a.id == input.accountId)
        .firstOrNull;
    return FormRowsCard(
      rows: <Widget>[
        if (!input.isTransfer)
          FormRow(
            label: l.fieldAccount,
            value: account?.name ?? l.txPickAccount,
            onTap: () => _pickAccount(context, l),
          ),
        FormRow(
          label: l.txDate,
          value: formatFullDate(input.date, lang),
          onTap: () => _pickDay(context),
        ),
        FormRow(
          label: l.txNoteLabel,
          child: TextField(
            controller: note,
            textAlign: TextAlign.end,
            textCapitalization: TextCapitalization.sentences,
            decoration: inlineFieldDecoration(l.optional),
          ),
        ),
      ],
    );
  }

  Future<void> _pickAccount(BuildContext context, AppLocalizations l) async {
    final int? id = await showAccountPicker(
      context,
      title: l.txPickAccount,
      accounts: state.accounts,
      selectedId: state.input.accountId,
    );
    if (id != null) cubit.setAccount(id);
  }

  /// Любой прошлый день; будущее — не дальше завтрашнего.
  Future<void> _pickDay(BuildContext context) async {
    final DateTime date = state.input.date;
    final DateTime tomorrow = DateTime.now().add(const Duration(days: 1));
    final DateTime first = DateTime(2000);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: date.isBefore(first) ? date : first,
      lastDate: date.isAfter(tomorrow) ? date : tomorrow,
    );
    if (picked != null) cubit.setDay(picked);
  }
}
