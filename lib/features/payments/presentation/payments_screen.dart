import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/ui/empty_hint.dart';
import '../../../core/ui/form_rows.dart';
import '../../../l10n/app_localizations.dart';
import '../../categories/domain/category.dart';
import '../domain/payment_timeline.dart';
import '../domain/payments_overview.dart';
import '../domain/recurring_payment.dart';
import 'cubit/payments_cubit.dart';
import 'cubit/payments_state.dart';
import 'widgets/payment_catalog_row.dart';
import 'widgets/payments_summary_card.dart';
import 'widgets/soon_payments.dart';

/// «Платежи» (D1): сколько осталось оплатить в месяце, «Скоро» с
/// «Оплатить» и «Это она?», «Оплачено в этом месяце», все платежи и
/// архив. «+» — новый платёж, тап по платежу — правка.
class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<PaymentsCubit>(
      create: (_) => getIt<PaymentsCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(l.payTitle),
          actions: <Widget>[
            IconButton(
              tooltip: l.payAdd,
              icon: const Icon(Icons.add_rounded),
              onPressed: () => context.push(AppRoutes.newPayment),
            ),
          ],
        ),
        body: BlocBuilder<PaymentsCubit, PaymentsState>(
          builder: (BuildContext context, PaymentsState state) =>
              switch (state) {
                PaymentsLoading() => const SizedBox.expand(),
                final PaymentsLoaded s => _Body(state: s),
              },
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.state});

  final PaymentsLoaded state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final PaymentsOverview o = state.overview;
    if (o.all.isEmpty && o.archived.isEmpty) return const _Empty();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      children: <Widget>[
        PaymentsSummaryCard(overview: o),
        if (o.soon.isNotEmpty) ...<Widget>[
          FormSectionLabel(l.paySoon),
          SoonPayments(
            items: o.soon,
            today: o.today,
            categories: state.categories,
          ),
        ],
        if (o.paidThisMonth.isNotEmpty) ...<Widget>[
          FormSectionLabel(l.payPaidThisMonth),
          SoonPayments(
            items: o.paidThisMonth,
            today: o.today,
            categories: state.categories,
          ),
        ],
        if (o.all.isNotEmpty) ...<Widget>[
          FormSectionLabel(l.payAll),
          _Catalog(timelines: o.all, categories: state.categories),
        ],
        if (o.archived.isNotEmpty) ...<Widget>[
          FormSectionLabel(l.payArchive),
          _Catalog(
            timelines: PaymentTimeline.all(o.archived, const []),
            categories: state.categories,
          ),
        ],
      ],
    );
  }
}

/// Карточка строк «Все платежи» или «Архив»; тап — правка.
class _Catalog extends StatelessWidget {
  const _Catalog({required this.timelines, required this.categories});

  final List<PaymentTimeline> timelines;
  final Map<int, Category> categories;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          for (final (int i, PaymentTimeline t)
              in timelines.indexed) ...<Widget>[
            if (i > 0) const Divider(indent: 58, endIndent: 12),
            PaymentCatalogRow(
              timeline: t,
              category: categories[t.payment.categoryId],
              onTap: () => _edit(context, t.payment),
            ),
          ],
        ],
      ),
    );
  }

  void _edit(BuildContext context, RecurringPayment p) =>
      context.push(AppRoutes.payment(p.id));
}

/// Платежей нет: зачем они и «Добавить платёж».
class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return ListView(
      children: <Widget>[
        EmptyHint(icon: Icons.event_repeat_rounded, text: l.payEmpty),
        const SizedBox(height: 16),
        Center(
          child: FilledButton.icon(
            onPressed: () => context.push(AppRoutes.newPayment),
            icon: const Icon(Icons.add_rounded),
            label: Text(l.payAdd),
          ),
        ),
      ],
    );
  }
}
