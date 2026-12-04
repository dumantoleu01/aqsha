import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/due_payment.dart';
import '../cubit/free_money_cubit.dart';
import '../cubit/free_money_state.dart';
import 'due_payment_row.dart';

/// Главная (D3): «Ближайшие платежи · Все ›» и до трёх платежей; тап —
/// список платежей. Платежей нет — приглашение добавить.
class UpcomingPaymentsCard extends StatelessWidget {
  const UpcomingPaymentsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FreeMoneyCubit, FreeMoneyState>(
      builder: (BuildContext context, FreeMoneyState state) => switch (state) {
        FreeMoneyLoading() => const SizedBox.shrink(),
        final FreeMoneyLoaded s => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _Header(onAll: () => context.push(AppRoutes.payments)),
            if (!s.hasPayments)
              const _Invite()
            else if (s.upcoming.isNotEmpty)
              _Rows(state: s),
          ],
        ),
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onAll});

  final VoidCallback onAll;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Row(
      children: <Widget>[
        Expanded(child: FormSectionLabel(l.freeUpcoming)),
        TextButton(
          onPressed: onAll,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(l.freeAll),
              const Icon(Icons.chevron_right_rounded, size: 18),
            ],
          ),
        ),
      ],
    );
  }
}

class _Rows extends StatelessWidget {
  const _Rows({required this.state});

  final FreeMoneyLoaded state;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          for (final (int i, DuePayment item)
              in state.upcoming.indexed) ...<Widget>[
            if (i > 0) const Divider(indent: 58, endIndent: 12),
            DuePaymentRow(
              item: item,
              today: state.free.today,
              category: state.categories[item.payment.categoryId],
              pins: false,
              onTap: () => context.push(AppRoutes.payments),
            ),
          ],
        ],
      ),
    );
  }
}

/// «Добавьте обязательные платежи — вычтем их заранее» → новый платёж.
class _Invite extends StatelessWidget {
  const _Invite();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: Icon(Icons.event_repeat_rounded, color: context.skin.accent),
        title: Text(
          l.freeNoPayments,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: context.skin.muted),
        ),
        trailing: Icon(Icons.add_rounded, color: context.skin.accent),
        onTap: () => context.push(AppRoutes.newPayment),
      ),
    );
  }
}
