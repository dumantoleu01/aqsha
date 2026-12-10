import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../domain/card_target.dart';
import '../../domain/match_statement_cards.dart';
import '../../domain/opening_fix.dart';
import '../../domain/parsed_statement.dart';
import '../../domain/statement_group.dart';
import 'new_account_sheet.dart';
import 'statement_new_account_tile.dart';
import 'statement_opening_fix_tile.dart';

/// Заголовок карты в предпросмотре: «Super Card ••1707 · в банке 929,46 ₸»,
/// куда записать её строки, новый счёт с «Изменить» и поправка начального
/// остатка своего счёта. У выписки без цифр — без заголовка карты.
class StatementCardHeader extends StatelessWidget {
  const StatementCardHeader({
    super.key,
    required this.group,
    required this.bank,
    required this.accounts,
    required this.taken,
    required this.onTarget,
    required this.onOpeningFix,
  });

  final StatementGroup group;
  final StatementBank bank;
  final List<Account> accounts;

  /// Цифры, которые новому счёту этой карты брать нельзя (→ чьи).
  final Map<String, String> taken;
  final ValueChanged<CardTarget> onTarget;
  final ValueChanged<bool> onOpeningFix;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final StatementCard card = group.card;
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (card.digitsLabel case final String digits)
              _CardTitle(card: card, digits: digits),
            DropdownButtonFormField<CardTarget>(
              initialValue: group.target,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l.fieldAccount,
                border: const OutlineInputBorder(),
                isDense: true,
              ),
              items: <DropdownMenuItem<CardTarget>>[
                for (final CardTarget t in cardTargetOptions(
                  card,
                  bank,
                  accounts,
                  current: group.target,
                ))
                  DropdownMenuItem<CardTarget>(
                    value: t,
                    child: Text(
                      _label(t, l),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (CardTarget? t) {
                if (t != null) onTarget(t);
              },
            ),
            if (group.target case CreateCardAccount(
              :final PlannedStatementAccount account,
            ))
              StatementNewAccountTile(
                account: account,
                onEdit: () => _edit(context, account),
              ),
            if (group.openingFix case final OpeningFix fix)
              StatementOpeningFixTile(fix: fix, onChanged: onOpeningFix),
          ],
        ),
      ),
    );
  }

  Future<void> _edit(
    BuildContext context,
    PlannedStatementAccount account,
  ) async {
    final PlannedStatementAccount? edited = await showNewAccountSheet(
      context,
      account: account,
      taken: taken,
    );
    if (edited != null) onTarget(CardTarget.create(edited));
  }

  String _label(CardTarget t, AppLocalizations l) => switch (t) {
    ExistingCardAccount(:final int accountId) =>
      accounts.firstWhere((Account a) => a.id == accountId).name,
    CreateCardAccount(:final PlannedStatementAccount account) =>
      l.impCreateAccount(account.name),
    SkipCard() => l.impSkipCard,
  };
}

/// «💳 Super Card ••1707      в банке 929,46 ₸».
class _CardTitle extends StatelessWidget {
  const _CardTitle({required this.card, required this.digits});

  final StatementCard card;
  final String digits;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final int? balance = card.balanceMinor;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: <Widget>[
          const Icon(Icons.credit_card, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${card.product ?? l.accTypeCard} $digits',
              style: text.titleSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (balance != null)
            Text(
              l.impCardBalance(Money(balance).format()),
              style: context.skin.amount(text.bodyMedium!),
            ),
        ],
      ),
    );
  }
}
