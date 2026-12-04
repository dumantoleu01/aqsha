import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/transaction_filter.dart';
import 'cubit/transaction_search_cubit.dart';
import 'cubit/transaction_search_state.dart';
import 'widgets/search_field.dart';
import 'widgets/search_filter_chips.dart';
import 'widgets/search_results.dart';

/// Поиск по записям всех месяцев: строка ввода (заметка, место, категория,
/// сумма), фильтры Счёт · Категория · Тип · Источник · Период и найденное
/// по месяцам. Тап по записи — правка. [initial] — готовый фильтр (из
/// «Отчётов»: категория за период): ищется сразу, клавиатура не всплывает.
class TransactionSearchScreen extends StatelessWidget {
  const TransactionSearchScreen({super.key, this.initial});

  final TransactionFilter? initial;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TransactionFilter? initial = this.initial;
    return BlocProvider<TransactionSearchCubit>(
      create: (_) {
        final TransactionSearchCubit cubit = getIt<TransactionSearchCubit>();
        if (initial != null) cubit.open(initial);
        return cubit;
      },
      child: Builder(
        builder: (BuildContext context) => Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            titleSpacing: 16,
            title: SearchField(
              autofocus: initial == null,
              onChanged: context.read<TransactionSearchCubit>().setText,
            ),
            actions: <Widget>[
              TextButton(onPressed: context.pop, child: Text(l.cancel)),
              const SizedBox(width: 8),
            ],
          ),
          body: BlocBuilder<TransactionSearchCubit, TransactionSearchState>(
            builder: (BuildContext context, TransactionSearchState state) =>
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    SearchFilterChips(state: state),
                    Expanded(child: SearchResults(state: state)),
                  ],
                ),
          ),
        ),
      ),
    );
  }
}
