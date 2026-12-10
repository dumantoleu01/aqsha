import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../core/ui/multi_select_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/presentation/account_type_icon.dart';
import '../cubit/transactions_cubit.dart';
import '../cubit/transactions_state.dart';
import 'filter_chip_button.dart';

/// Над лентой «Операций»: «Все счета ▾» или «Счёт: Kaspi ✕» и остаток
/// выбранных счетов. Тап — шторка со счетами (можно несколько).
class LedgerAccountBar extends StatelessWidget {
  const LedgerAccountBar({super.key, required this.state, required this.cubit});

  final TransactionsState state;
  final TransactionsCubit cubit;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final List<Account> chosen = state.accounts;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
      child: Row(
        children: <Widget>[
          FilterChipButton(
            label: _label(l, chosen),
            active: chosen.isNotEmpty,
            onTap: () => _pick(context),
            onClear: () => cubit.filterAccounts(<int>{}),
          ),
          const SizedBox(width: 12),
          if (chosen.isNotEmpty)
            Expanded(
              child: Text(
                l.txAccountBalance(Money(state.accountsBalanceMinor).format()),
                textAlign: TextAlign.end,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.skin.amount(
                  text.labelLarge!.copyWith(color: context.skin.muted),
                ),
              ),
            ),
        ],
      ),
    );
  }

  static String _label(AppLocalizations l, List<Account> chosen) =>
      switch (chosen) {
        <Account>[] => l.txAllAccounts,
        <Account>[final Account one] => l.filterValue(l.fieldAccount, one.name),
        _ => l.filterValue(l.fieldAccount, '${chosen.length}'),
      };

  Future<void> _pick(BuildContext context) async {
    final AppLocalizations l = AppLocalizations.of(context);
    final List<Account> options = await cubit.accountOptions();
    if (!context.mounted) return;
    final Set<int>? picked = await showMultiSelectSheet<int>(
      context,
      title: l.fieldAccount,
      options: <MultiSelectOption<int>>[
        for (final Account a in options)
          MultiSelectOption<int>(
            value: a.id,
            label: a.name,
            subtitle: a.balance.format(),
            leading: Icon(accountTypeIcon(a.type)),
          ),
      ],
      selected: state.accountIds,
    );
    if (picked != null) await cubit.filterAccounts(picked);
  }
}
