import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/enums.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/presentation/widgets/account_picker_sheet.dart';
import '../../../categories/domain/category.dart';
import '../../../categories/presentation/widgets/category_picker_sheet.dart';
import '../../domain/payment_input.dart';
import '../../domain/payment_schedule.dart';
import '../cubit/payment_form_cubit.dart';
import '../cubit/payment_form_state.dart';
import '../payment_labels.dart';
import 'count_stepper.dart';
import 'reminder_sheet.dart';
import 'schedule_sheet.dart';

/// «Счёт» и «Категория» — выбор в шторке.
class PaymentWhereRows extends StatelessWidget {
  const PaymentWhereRows({super.key, required this.state});

  final PaymentFormReady state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final PaymentFormCubit cubit = context.read<PaymentFormCubit>();
    final PaymentInput i = state.input;
    final Account? account = state.accounts
        .where((Account a) => a.id == i.accountId)
        .firstOrNull;
    final Category? category = state.categories
        .where((Category c) => c.id == i.categoryId)
        .firstOrNull;
    return FormRowsCard(
      rows: <Widget>[
        FormRow(
          label: l.payAccount,
          value: account?.name ?? l.payNeedAccount,
          onTap: () async {
            final int? id = await showAccountPicker(
              context,
              title: l.payAccount,
              accounts: state.accounts,
              selectedId: i.accountId,
            );
            if (id != null) cubit.setAccount(id);
          },
        ),
        FormRow(
          label: l.payCategory,
          value: category?.localizedName(lang) ?? l.payNoCategory,
          onTap: () async {
            final int? id = await showCategoryPicker(
              context,
              title: l.payCategory,
              categories: state.categories,
              selectedId: i.categoryId,
            );
            if (id != null) cubit.setCategory(id);
          },
        ),
      ],
    );
  }
}

/// «Когда платить», «Учитывать с», у рассрочки и кредита — «Сколько
/// платежей» и «Уже оплачено».
class PaymentScheduleRows extends StatelessWidget {
  const PaymentScheduleRows({super.key, required this.state});

  final PaymentFormReady state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String lang = Localizations.localeOf(context).languageCode;
    final PaymentFormCubit cubit = context.read<PaymentFormCubit>();
    final PaymentInput i = state.input;
    final int total = i.totalCount ?? defaultPaymentCount;
    return FormRowsCard(
      rows: <Widget>[
        FormRow(
          label: l.paySchedule,
          value: scheduleLabel(l, i.schedule, lang),
          onTap: () async {
            final PaymentSchedule? s = await showScheduleSheet(
              context,
              i.schedule,
            );
            if (s != null) cubit.setSchedule(s);
          },
        ),
        FormRow(
          label: l.payStart,
          value: dayMonthYear(i.startDate, lang),
          onTap: () async {
            final DateTime? d = await showDatePicker(
              context: context,
              initialDate: i.startDate,
              firstDate: DateTime(2000),
              lastDate: DateTime(i.startDate.year + 5),
            );
            if (d != null) cubit.setStartDate(d);
          },
        ),
        if (i.counted) ...<Widget>[
          FormRow(
            label: l.payCount,
            child: Align(
              alignment: Alignment.centerRight,
              child: CountStepper(
                value: total,
                min: i.paidCount < 1 ? 1 : i.paidCount,
                onChanged: cubit.setTotalCount,
              ),
            ),
          ),
          FormRow(
            label: l.payPaidBefore,
            child: Align(
              alignment: Alignment.centerRight,
              child: CountStepper(
                value: i.paidCount,
                min: state.markCount,
                max: total,
                label: l.payProgress(i.paidCount, total),
                onChanged: cubit.setPaidCount,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// «Напомнить: за 1 день · в 10:00 · пуш на телефоне»; уведомления
/// запрещены — подсказка.
class PaymentReminderRow extends StatelessWidget {
  const PaymentReminderRow({super.key, required this.state});

  final PaymentFormReady state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final PaymentFormCubit cubit = context.read<PaymentFormCubit>();
    final PaymentReminder r = state.input.reminder;
    final TextStyle? hint = Theme.of(
      context,
    ).textTheme.bodySmall?.copyWith(color: context.skin.muted);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FormRowsCard(
          rows: <Widget>[
            FormRow(
              label: l.payReminder,
              value: reminderLabel(l, r),
              onTap: () async {
                final PaymentReminder? next = await showReminderSheet(
                  context,
                  r,
                );
                if (next != null) await cubit.setReminder(next);
              },
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            state.notificationsOff && r != PaymentReminder.off
                ? l.payNotifDenied
                : (r == PaymentReminder.off ? '' : l.payReminderHint),
            style: state.notificationsOff
                ? hint?.copyWith(color: context.skin.error)
                : hint,
          ),
        ),
      ],
    );
  }
}
