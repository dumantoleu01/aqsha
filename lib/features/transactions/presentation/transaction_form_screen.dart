import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/transaction_form_cubit.dart';
import 'cubit/transaction_form_state.dart';
import 'widgets/transaction_form_body.dart';

/// Новая операция или правка [transactionId]: расход, доход или перевод.
class TransactionFormScreen extends StatelessWidget {
  const TransactionFormScreen({super.key, this.transactionId});

  /// `null` — новая операция.
  final int? transactionId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TransactionFormCubit>(
      // Другой id в той же странице маршрута — новая форма.
      key: ValueKey<int?>(transactionId),
      create: (_) =>
          getIt<TransactionFormCubit>()..load(transactionId: transactionId),
      child: BlocConsumer<TransactionFormCubit, TransactionFormState>(
        listenWhen: (TransactionFormState a, TransactionFormState b) =>
            b is TransactionFormDone || b is TransactionFormNotFound,
        listener: _close,
        buildWhen: (TransactionFormState a, TransactionFormState b) =>
            a.runtimeType != b.runtimeType,
        builder: (BuildContext context, TransactionFormState state) {
          final AppLocalizations l = AppLocalizations.of(context);
          return Scaffold(
            appBar: AppBar(
              title: Text(transactionId == null ? l.txNew : l.txEdit),
            ),
            body: switch (state) {
              final TransactionFormReady ready =>
                ready.accounts.isEmpty
                    ? const _NoAccounts()
                    : TransactionFormBody(initial: ready),
              TransactionFormLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              TransactionFormDone() ||
              TransactionFormNotFound() => const SizedBox.shrink(),
            },
          );
        },
      ),
    );
  }

  void _close(BuildContext context, TransactionFormState state) {
    if (state is TransactionFormNotFound) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).txNotFound)),
      );
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/transactions');
    }
  }
}

class _NoAccounts extends StatelessWidget {
  const _NoAccounts();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(l.txNeedAccount, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.go('/settings/accounts/new'),
              child: Text(l.txCreateAccount),
            ),
          ],
        ),
      ),
    );
  }
}
