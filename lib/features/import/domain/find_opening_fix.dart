import 'package:injectable/injectable.dart';

import '../../accounts/domain/account.dart';
import '../../accounts/domain/accounts_repository.dart';
import 'card_target.dart';
import 'opening_fix.dart';
import 'parsed_statement.dart';

/// Нужна ли поправка начального остатка, если записать карту [card] в
/// [target]: только для своего счёта и только когда банк написал остаток на
/// начало выписки (Kaspi). Остатки сходятся — `null`. Новый счёт получает
/// начальный остаток при создании, ему поправка не нужна.
@lazySingleton
class FindOpeningFix {
  FindOpeningFix(this._accounts);

  final AccountsRepository _accounts;

  Future<OpeningFix?> call(StatementCard card, CardTarget target) async {
    final int? bank = card.openingMinor;
    final DateTime? date = card.periodStart;
    if (bank == null || date == null) return null;
    if (target is! ExistingCardAccount) return null;
    final Account? account = await _accounts.findAccount(target.accountId);
    if (account == null) return null;
    final int before = await _accounts.balanceBefore(account.id, date);
    if (before == bank) return null;
    return OpeningFix(
      accountId: account.id,
      date: date,
      bankMinor: bank,
      fromMinor: account.initialBalanceMinor,
      toMinor: account.initialBalanceMinor + bank - before,
    );
  }
}
