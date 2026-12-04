import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/due_payment.dart';
import '../cubit/day_payments_cubit.dart';
import 'due_payment_row.dart';
import 'paid_snack_bar.dart';

/// Шторка дня в календаре: «Платежи по графику» этого дня с «Оплатить»;
/// платежей нет — ничего.
class DayPaymentsSection extends StatelessWidget {
  const DayPaymentsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final DayPaymentsCubit cubit = context.read<DayPaymentsCubit>();
    final List<DuePayment> items = context.watch<DayPaymentsCubit>().state;
    if (items.isEmpty) return const SizedBox.shrink();
    final DateTime today = DateTime.now();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FormSectionLabel(l.payDayPayments),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: <Widget>[
                for (final DuePayment item in items)
                  DuePaymentRow(
                    item: item,
                    today: today,
                    category: null,
                    pins: false,
                    onTap: () =>
                        context.push(AppRoutes.payment(item.payment.id)),
                    onPay: () => markPaidWithUndo(
                      context,
                      name: item.payment.name,
                      mark: () => cubit.pay(item),
                      undo: cubit.undo,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
