import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../domain/card_target.dart';
import '../../domain/match_statement_cards.dart';
import '../../domain/parsed_statement.dart';
import '../../domain/statement_group.dart';

/// Заголовок карты в предпросмотре: «Super Card ••1707 · в банке 929,46 ₸»
/// и куда записать её строки. У выписки без цифр — только выбор счёта.
class StatementCardHeader extends StatelessWidget {
  const StatementCardHeader({
    super.key,
    required this.group,
    required this.bank,
    required this.accounts,
    required this.onTarget,
  });

  final StatementGroup group;
  final StatementBank bank;
  final List<Account> accounts;
  final ValueChanged<CardTarget> onTarget;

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
          ],
        ),
      ),
    );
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
