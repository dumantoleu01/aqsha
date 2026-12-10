import '../../accounts/domain/account.dart';
import 'card_target.dart';
import 'statement_group.dart';

/// Что не так с новым счётом карты после «Изменить».
enum NewAccountProblem {
  /// Пустое название.
  nameMissing,

  /// Не 4 цифры (пусто — можно: счёт без цифр).
  digitsShort,

  /// Цифры уже у другого счёта ([NewAccountIssue.owner]).
  digitsTaken,
}

/// Проблема и, у занятых цифр, чьи они.
typedef NewAccountIssue = ({NewAccountProblem problem, String? owner});

/// Цифры, которые новому счёту карты [card] брать нельзя, → чьи они:
/// активные счета и другие новые счета этой выписки.
Map<String, String> takenDigits(
  List<StatementGroup> groups,
  int card,
  List<Account> active,
) => <String, String>{
  for (final Account a in active)
    if (a.lastDigits case final String d) d: a.name,
  for (final (int i, StatementGroup g) in groups.indexed)
    if (i != card)
      if (g.target case CreateCardAccount(
        :final PlannedStatementAccount account,
      ))
        if (account.lastDigits case final String d) d: account.name,
};

/// Название и цифры из «Изменить»; `null` — всё в порядке.
NewAccountIssue? checkNewAccount(
  String name,
  String digits,
  Map<String, String> taken,
) {
  if (name.trim().isEmpty) {
    return (problem: NewAccountProblem.nameMissing, owner: null);
  }
  final String d = digits.trim();
  if (d.isEmpty) return null;
  if (!isLastDigits(d)) {
    return (problem: NewAccountProblem.digitsShort, owner: null);
  }
  final String? owner = taken[d];
  if (owner == null) return null;
  return (problem: NewAccountProblem.digitsTaken, owner: owner);
}

/// Новый счёт с правками: имя без пробелов по краям, пустые цифры — без
/// цифр.
PlannedStatementAccount editNewAccount(
  PlannedStatementAccount account, {
  required String name,
  required String digits,
}) {
  final String d = digits.trim();
  return account.copyWith(name: name.trim(), lastDigits: d.isEmpty ? null : d);
}
