import '../../accounts/domain/account.dart';
import 'card_target.dart';
import 'parsed_statement.dart';

/// Счёт для каждой карты выписки: активный счёт с теми же цифрами; у
/// выписки с одной картой — единственный свой счёт без цифр с именем банка
/// («Kaspi Gold» для Kaspi); иначе у карты с цифрами — «Создать «Freedom
/// ••1707»», без цифр — счёт по умолчанию ([defaultAccountId]).
List<CardTarget> matchStatementCards(
  ParsedStatement statement,
  List<Account> active,
  int defaultAccountId,
) => <CardTarget>[
  for (final StatementCard card in statement.cards)
    _match(
      card,
      statement.bank,
      active,
      defaultAccountId,
      byName: statement.cards.length == 1,
    ),
];

CardTarget _match(
  StatementCard card,
  StatementBank bank,
  List<Account> active,
  int defaultAccountId, {
  required bool byName,
}) {
  final String? digits = card.lastDigits;
  for (final Account a in active) {
    if (digits != null && a.lastDigits == digits) {
      return CardTarget.existing(a.id);
    }
  }
  final Account? named = byName ? _bankAccount(bank, active) : null;
  if (named != null) return CardTarget.existing(named.id);
  if (digits == null) return CardTarget.existing(defaultAccountId);
  return CardTarget.create(plannedCardAccount(card, bank));
}

/// Единственный активный счёт без цифр, в имени которого есть банк.
Account? _bankAccount(StatementBank bank, List<Account> active) {
  final String label = bank.label.toLowerCase();
  final List<Account> named = <Account>[
    for (final Account a in active)
      if (a.lastDigits == null && a.name.toLowerCase().contains(label)) a,
  ];
  return named.length == 1 ? named.single : null;
}

/// Новый счёт для карты: «Freedom ••1707»; у карты без цифр — «Halyk».
PlannedStatementAccount plannedCardAccount(
  StatementCard card,
  StatementBank bank,
) {
  final String? digits = card.lastDigits;
  return PlannedStatementAccount(
    name: digits == null ? bank.label : '${bank.label} ••$digits',
    lastDigits: digits,
    balanceMinor: card.balanceMinor,
  );
}

/// Что можно выбрать у карты: свои счета; «Создать» — если активного счёта
/// с цифрами карты нет (у карты без цифр — всегда), с правками из
/// [current]; «Не импортировать» — у карты с цифрами (выписка без цифр
/// пишется целиком в выбранный счёт).
List<CardTarget> cardTargetOptions(
  StatementCard card,
  StatementBank bank,
  List<Account> active, {
  CardTarget? current,
}) {
  final String? digits = card.lastDigits;
  final bool owned =
      digits != null && active.any((Account a) => a.lastDigits == digits);
  return <CardTarget>[
    for (final Account a in active) CardTarget.existing(a.id),
    if (!owned)
      current is CreateCardAccount
          ? current
          : CardTarget.create(plannedCardAccount(card, bank)),
    if (digits != null) const CardTarget.skip(),
  ];
}
