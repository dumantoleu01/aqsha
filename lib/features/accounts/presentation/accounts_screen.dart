import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/skin_context.dart';
import '../../../core/theme/skin_tokens.dart';
import '../../../core/ui/enum_labels.dart';
import '../../../core/ui/form_rows.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/account.dart';
import 'account_type_icon.dart';
import 'cubit/accounts_cubit.dart';
import 'cubit/accounts_state.dart';

/// Счета: активные, ниже — «Архив». Тап — правка счёта.
class AccountsScreen extends StatelessWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<AccountsCubit>(
      create: (_) => getIt<AccountsCubit>(),
      child: Scaffold(
        appBar: AppBar(title: Text(l.accTitle)),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.go('/settings/accounts/new'),
          child: const Icon(Icons.add),
        ),
        body: BlocBuilder<AccountsCubit, AccountsState>(
          builder: (BuildContext context, AccountsState state) =>
              switch (state) {
                AccountsLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                AccountsLoaded(
                  :final List<Account> accounts,
                  :final List<Account> archived,
                ) =>
                  accounts.isEmpty && archived.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              l.accEmpty,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : _List(accounts: accounts, archived: archived),
              },
        ),
      ),
    );
  }
}

class _List extends StatelessWidget {
  const _List({required this.accounts, required this.archived});

  final List<Account> accounts;
  final List<Account> archived;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: <Widget>[
        for (final (int i, Account a) in accounts.indexed) ...<Widget>[
          if (i > 0) const Divider(height: 1),
          _AccountTile(account: a),
        ],
        if (archived.isNotEmpty) ...<Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: FormSectionLabel(l.archiveSection),
          ),
          for (final Account a in archived) _AccountTile(account: a),
        ],
      ],
    );
  }
}

class _AccountTile extends StatelessWidget {
  const _AccountTile({required this.account});

  final Account account;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool archived = account.isArchived;
    final Color color = archived
        ? context.skin.muted
        : (account.balance.isNegative ? scheme.error : scheme.onSurface);
    return ListTile(
      onTap: () => context.push('/settings/accounts/${account.id}'),
      leading: CircleAvatar(child: Icon(accountTypeIcon(account.type))),
      title: Text(
        account.name,
        style: archived ? TextStyle(color: context.skin.muted) : null,
      ),
      subtitle: Text(
        <String>[
          accountTypeLabel(l, account.type),
          ?account.digitsLabel,
        ].join(' · '),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            account.balance.format(),
            style: context.skin.amount(
              Theme.of(context).textTheme.titleMedium!.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (archived)
            IconButton(
              tooltip: l.restore,
              icon: const Icon(Icons.unarchive_outlined),
              onPressed: () =>
                  context.read<AccountsCubit>().restore(account.id),
            ),
        ],
      ),
    );
  }
}
