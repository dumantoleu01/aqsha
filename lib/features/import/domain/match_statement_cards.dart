import '../../accounts/domain/account.dart';
import 'card_target.dart';
import 'parsed_statement.dart';

/// Счёт для каждой карты выписки: активный счёт с теми же цифрами; цифр
/// нет у счетов — «Создать «Freedom ••1707»»; у карты нет цифр — счёт по
/// умолчанию ([defaultAccountId]).
List<CardTarget> matchStatementCards(
  ParsedStatement statement,
  List<Account> active,
  int defaultAccountId,
) => <CardTarget>[
  for (final StatementCard card in statement.cards)
    _match(card, statement.bank, active, defaultAccountId),
];

CardTarget _match(
  StatementCard card,
  StatementBank bank,
  List<Account> active,
  int defaultAccountId,
) {
  final String? digits = card.lastDigits;
  if (digits == null) return CardTarget.existing(defaultAccountId);
  for (final Account a in active) {
    if (a.lastDigits == digits) return CardTarget.existing(a.id);
  }
  return CardTarget.create(plannedCardAccount(card, bank)!);
}

/// Новый счёт для карты с цифрами; без цифр — `null`.
PlannedStatementAccount? plannedCardAccount(
  StatementCard card,
  StatementBank bank,
) {
  final String? digits = card.lastDigits;
  if (digits == null) return null;
  return PlannedStatementAccount(
    name: '${bank.label} ••$digits',
    lastDigits: digits,
    balanceMinor: card.balanceMinor,
  );
}

/// Что можно выбрать у карты: свои счета; «Создать» — если у карты есть
/// цифры и активного счёта с ними нет; «Не импортировать» — у карты с
/// цифрами (выписка без цифр пишется целиком в выбранный счёт).
List<CardTarget> cardTargetOptions(
  StatementCard card,
  StatementBank bank,
  List<Account> active,
) {
  final String? digits = card.lastDigits;
  final PlannedStatementAccount? planned = plannedCardAccount(card, bank);
  return <CardTarget>[
    for (final Account a in active) CardTarget.existing(a.id),
    if (planned != null && !active.any((Account a) => a.lastDigits == digits))
      CardTarget.create(planned),
    if (digits != null) const CardTarget.skip(),
  ];
}
