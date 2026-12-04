import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/presentation/widgets/account_picker_sheet.dart';
import '../../domain/transaction_input.dart';
import '../cubit/transaction_form_cubit.dart';
import '../cubit/transaction_form_state.dart';

/// Перевод: «Со счёта» и «На счёт» с текущим остатком и остатком после
/// перевода; между ними — «поменять местами».
class TransferAccountsCard extends StatelessWidget {
  const TransferAccountsCard({
    super.key,
    required this.state,
    required this.cubit,
  });

  final TransactionFormReady state;
  final TransactionFormCubit cubit;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TransactionInput input = state.input;
    final bool same =
        state.error == TransactionInputError.sameAccounts ||
        state.error == TransactionInputError.transferTarget;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _AccountLine(
              label: l.txFromAccount,
              accountId: input.accountId,
              state: state,
              onPick: cubit.setAccount,
            ),
            Row(
              children: <Widget>[
                Expanded(child: Divider(color: skin.line)),
                IconButton.filledTonal(
                  tooltip: l.txSwapAccounts,
                  icon: const Icon(Icons.swap_vert, size: 20),
                  onPressed: input.transferAccountId == null
                      ? null
                      : () => cubit.setAccount(input.transferAccountId!),
                ),
                Expanded(child: Divider(color: skin.line)),
              ],
            ),
            _AccountLine(
              label: l.txToAccount,
              accountId: input.transferAccountId,
              state: state,
              onPick: cubit.setTransferAccount,
            ),
            if (same)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  state.accounts.length < 2
                      ? l.txNeedSecondAccount
                      : l.txSameAccounts,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: skin.error),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// «СО СЧЁТА · Kaspi Gold ··· 214 500 ₸ / после: 164 500 ₸».
class _AccountLine extends StatelessWidget {
  const _AccountLine({
    required this.label,
    required this.accountId,
    required this.state,
    required this.onPick,
  });

  final String label;
  final int? accountId;
  final TransactionFormReady state;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    final Account? account = state.accounts
        .where((Account a) => a.id == accountId)
        .firstOrNull;
    final int? after = accountId == null
        ? null
        : state.balanceAfter(accountId!);
    return InkWell(
      onTap: () => _pick(context, l),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    label.toUpperCase(),
                    style: text.labelSmall?.copyWith(
                      color: skin.muted,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    account?.name ?? l.txPickAccount,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            if (account != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    account.balance.format(),
                    style: skin.amount(text.bodyMedium!),
                  ),
                  if (after != null)
                    Text(
                      l.txBalanceAfter(Money(after).format()),
                      style: skin.amount(
                        text.bodySmall!.copyWith(color: skin.muted),
                      ),
                    ),
                ],
              ),
            Icon(Icons.chevron_right, size: 20, color: skin.muted),
          ],
        ),
      ),
    );
  }

  Future<void> _pick(BuildContext context, AppLocalizations l) async {
    final int? id = await showAccountPicker(
      context,
      title: l.txPickAccount,
      accounts: state.accounts,
      selectedId: accountId,
    );
    if (id != null) onPick(id);
  }
}
