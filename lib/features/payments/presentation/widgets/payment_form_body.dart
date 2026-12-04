import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/ui/archive_actions.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/payment_input.dart';
import '../../domain/recurring_payment.dart';
import '../cubit/payment_form_cubit.dart';
import '../cubit/payment_form_state.dart';
import '../payment_labels.dart';
import 'payment_form_rows.dart';
import 'payment_kind_chips.dart';

/// Форма платежа: вид, название, сумма, счёт, категория, расписание,
/// число платежей, напоминание; «Последний платёж — …», «Сохранить» и
/// архив у правки.
class PaymentFormBody extends StatefulWidget {
  const PaymentFormBody({super.key, required this.initial});

  final PaymentFormReady initial;

  @override
  State<PaymentFormBody> createState() => _PaymentFormBodyState();
}

class _PaymentFormBodyState extends State<PaymentFormBody> {
  late final RecurringPayment? _original = widget.initial.original;
  late final TextEditingController _name = TextEditingController(
    text: _original?.name ?? '',
  );
  late final TextEditingController _amount = TextEditingController(
    text: _original == null ? '' : Money(_original.amountMinor).inputText,
  );

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final PaymentFormCubit cubit = context.read<PaymentFormCubit>();
    final PaymentFormReady state = context.select(
      (PaymentFormCubit c) => c.state is PaymentFormReady
          ? c.state as PaymentFormReady
          : widget.initial,
    );
    final RecurringPayment? original = state.original;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      children: <Widget>[
        FormSectionLabel(l.payKind),
        PaymentKindChips(selected: state.input.kind, onSelected: cubit.setKind),
        const SizedBox(height: 8),
        FormRowsCard(
          rows: <Widget>[
            FormRow(
              label: l.payName,
              child: InlineTextField(controller: _name, hint: l.payNameHint),
            ),
            FormRow(
              label: l.payAmount,
              child: InlineTextField(
                controller: _amount,
                hint: '0',
                number: true,
              ),
            ),
          ],
        ),
        PaymentWhereRows(state: state),
        PaymentScheduleRows(state: state),
        PaymentReminderRow(state: state),
        _Summary(state: state, amount: _amount),
        if (state.error case final PaymentInputError e)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: Text(
              _errorText(l, e),
              textAlign: TextAlign.center,
              style: TextStyle(color: context.skin.error),
            ),
          ),
        FilledButton.icon(
          onPressed: state.saving
              ? null
              : () => cubit.save(name: _name.text, amountText: _amount.text),
          icon: const Icon(Icons.check),
          label: Text(l.save),
        ),
        if (original != null) ...<Widget>[
          const SizedBox(height: 10),
          ArchiveActions(
            isArchived: original.isArchived,
            archiveHint: l.payArchiveHint,
            archivedNote: l.payArchived,
            onArchive: cubit.archive,
            onRestore: cubit.restore,
          ),
        ],
      ],
    );
  }

  static String _errorText(AppLocalizations l, PaymentInputError e) =>
      switch (e) {
        PaymentInputError.name => l.payEnterName,
        PaymentInputError.amount => l.payEnterAmount,
        PaymentInputError.account => l.payNeedAccount,
      };
}

/// «осталось 249 900 ₸ · Последний платёж — 20 мая 2027 г.» у рассрочки,
/// иначе «Ближайший платёж — 20 дек.».
class _Summary extends StatelessWidget {
  const _Summary({required this.state, required this.amount});

  final PaymentFormReady state;
  final TextEditingController amount;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final PaymentInput input = state.input;
    final DateTime? last = input.lastDate(markCount: state.markCount);
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: amount,
      builder: (BuildContext context, TextEditingValue v, Widget? _) {
        final int each = Money.tryParse(v.text)?.minorUnits ?? 0;
        final int? left = input.remainingCount;
        final List<String> parts = <String>[
          if (left != null && each > 0)
            l.payRemainingSum(Money(left * each).format()),
          if (last != null)
            l.payLastDate(dayMonthYear(last, lang))
          else
            l.payNextDate(shortDayMonth(input.nextDate(DateTime.now()), lang)),
        ];
        return Padding(
          padding: const EdgeInsets.fromLTRB(8, 10, 8, 12),
          child: Text(
            parts.join(' · '),
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: context.skin.muted),
          ),
        );
      },
    );
  }
}
