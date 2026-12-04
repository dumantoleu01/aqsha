import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/account_form_cubit.dart';
import 'cubit/account_form_state.dart';
import 'widgets/account_form_body.dart';

/// Новый счёт или правка [accountId] (в том числе архивного).
class AccountFormScreen extends StatelessWidget {
  const AccountFormScreen({super.key, this.accountId});

  /// `null` — новый счёт.
  final int? accountId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<AccountFormCubit>(
      // Другой id в той же странице маршрута — новая форма.
      key: ValueKey<int?>(accountId),
      create: (_) => getIt<AccountFormCubit>()..load(accountId: accountId),
      child: BlocConsumer<AccountFormCubit, AccountFormState>(
        listenWhen: (AccountFormState a, AccountFormState b) =>
            b is AccountFormDone || b is AccountFormNotFound,
        listener: _close,
        buildWhen: (AccountFormState a, AccountFormState b) =>
            a.runtimeType != b.runtimeType,
        builder: (BuildContext context, AccountFormState state) => Scaffold(
          appBar: AppBar(title: Text(accountId == null ? l.accNew : l.accEdit)),
          body: switch (state) {
            final AccountFormReady ready => AccountFormBody(initial: ready),
            AccountFormLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            AccountFormDone() ||
            AccountFormNotFound() => const SizedBox.shrink(),
          },
        ),
      ),
    );
  }

  void _close(BuildContext context, AccountFormState state) {
    if (state is AccountFormNotFound) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).accNotFound)),
      );
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/settings/accounts');
    }
  }
}
