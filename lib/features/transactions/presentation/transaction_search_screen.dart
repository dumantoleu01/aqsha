import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/transaction_search_cubit.dart';
import 'cubit/transaction_search_state.dart';
import 'widgets/search_field.dart';
import 'widgets/search_filter_chips.dart';
import 'widgets/search_results.dart';

/// Поиск по записям всех месяцев: строка ввода (заметка, место, категория,
/// сумма), фильтры Счёт · Категория · Тип · Источник и найденное по
/// месяцам. Тап по записи — правка.
class TransactionSearchScreen extends StatelessWidget {
  const TransactionSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<TransactionSearchCubit>(
      create: (_) => getIt<TransactionSearchCubit>(),
      child: Builder(
        builder: (BuildContext context) => Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            titleSpacing: 16,
            title: SearchField(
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
