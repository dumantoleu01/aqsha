import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_skin.dart';
import '../../../core/theme/skin_context.dart';
import '../../../core/ui/ornament_divider.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/ledger_day.dart';
import 'cubit/transactions_cubit.dart';
import 'cubit/transactions_state.dart';
import 'widgets/classic_ledger.dart';
import 'widgets/ledger_day_section.dart';
import 'widgets/selection_action_bar.dart';
import 'widgets/selection_app_bar.dart';

/// Лента операций по дням. В новых стилях день — карточка с итогом дня в
/// заголовке, у «Дала» под заголовком экрана — орнамент; «Классика» — как
/// до стилей. Долгий тап — режим выбора с панелью действий внизу.
class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TransactionsCubit>(
      create: (_) => getIt<TransactionsCubit>(),
      child: BlocBuilder<TransactionsCubit, TransactionsState>(
        builder: (BuildContext context, TransactionsState state) =>
            switch (state) {
              TransactionsLoading() => const _Frame(
                body: Center(child: CircularProgressIndicator()),
              ),
              final TransactionsLoaded loaded => _Loaded(state: loaded),
            },
      ),
    );
  }
}

class _Loaded extends StatelessWidget {
  const _Loaded({required this.state});

  final TransactionsLoaded state;

  @override
  Widget build(BuildContext context) {
    final TransactionsCubit cubit = context.read<TransactionsCubit>();
    if (!state.isSelecting) {
      return _Frame(body: _body(context));
    }
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? _) {
        if (!didPop) cubit.clearSelection();
      },
      child: Scaffold(
        appBar: SelectionAppBar(state: state, cubit: cubit),
        bottomNavigationBar: SelectionActionBar(
          cubit: cubit,
          count: state.selected.length,
        ),
        body: _body(context),
      ),
    );
  }

  Widget _body(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    if (state.items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(l.txEmpty, textAlign: TextAlign.center),
        ),
      );
    }
    final String lang = Localizations.localeOf(context).languageCode;
    final List<LedgerDay> days = groupLedgerByDay(state.items);
    if (context.skin.skin == AppSkin.classic) {
      return ClassicLedger(days: days, lang: lang, selected: state.selected);
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: <Widget>[
        for (final LedgerDay day in days)
          LedgerDaySection(
            key: ValueKey<DateTime>(day.date),
            day: day,
            lang: lang,
            selected: state.selected,
          ),
      ],
    );
  }
}

/// Обычный режим: заголовок экрана и кнопка «Операция».
class _Frame extends StatelessWidget {
  const _Frame({required this.body});

  final Widget body;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.txTitle),
        bottom: context.skin.skin == AppSkin.dala
            ? const OrnamentDivider()
            : null,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/transactions/new'),
        icon: const Icon(Icons.add),
        label: Text(l.txAdd),
      ),
      body: body,
    );
  }
}
