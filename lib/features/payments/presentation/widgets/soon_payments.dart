import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../categories/domain/category.dart';
import '../../domain/due_payment.dart';
import '../../domain/payment_mark.dart';
import '../cubit/payments_cubit.dart';
import 'due_payment_row.dart';
import 'paid_snack_bar.dart';

/// Карточка платежей по дате («Скоро» или «Оплачено в этом месяце»):
/// «Оплатить» и «Это она» с отменой в снекбаре; тап по строке — правка.
class SoonPayments extends StatelessWidget {
  const SoonPayments({
    super.key,
    required this.items,
    required this.today,
    required this.categories,
  });

  final List<DuePayment> items;
  final DateTime today;
  final Map<int, Category> categories;

  @override
  Widget build(BuildContext context) {
    final PaymentsCubit cubit = context.read<PaymentsCubit>();
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          for (final (int i, DuePayment item) in items.indexed) ...<Widget>[
            if (i > 0) const Divider(indent: 58, endIndent: 12),
            DuePaymentRow(
              item: item,
              today: today,
              category: categories[item.payment.categoryId],
              onTap: () => context.push(AppRoutes.payment(item.payment.id)),
              onPay: () => markPaidWithUndo(
                context,
                name: item.payment.name,
                mark: () => cubit.pay(item),
                undo: (PaymentMark m) => cubit.undo(m, deleteTransaction: true),
              ),
              onConfirmMatch: () => markPaidWithUndo(
                context,
                name: item.payment.name,
                mark: () => cubit.confirmMatch(item),
                undo: (PaymentMark m) =>
                    cubit.undo(m, deleteTransaction: false),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
