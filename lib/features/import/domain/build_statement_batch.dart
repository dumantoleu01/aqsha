import '../../accounts/domain/account.dart';
import 'card_target.dart';
import 'opening_balance.dart';
import 'statement_group.dart';
import 'statement_import_store.dart';
import 'statement_row.dart';

/// Предпросмотр → что записать. Новый счёт карты получает начальный
/// остаток, при котором текущий совпадёт с банком (при любых снятых
/// галочках). Свой счёт без цифр получает цифры карты, если они не заняты
/// другим активным счётом.
StatementImportBatch buildStatementBatch(
  List<StatementGroup> groups,
  List<Account> active,
) {
  final List<NewStatementAccount> created = <NewStatementAccount>[];
  final Map<int, String> digits = <int, String>{};
  final List<StatementImportEntry> entries = <StatementImportEntry>[];
  for (final StatementGroup g in groups) {
    final List<StatementRow> rows = g.included.toList();
    final int? accountId = switch (g.target) {
      ExistingCardAccount(:final int accountId) => accountId,
      CreateCardAccount() => -(created.length + 1),
      SkipCard() => null,
    };
    if (accountId == null) continue;
    if (g.target case CreateCardAccount(
      :final PlannedStatementAccount account,
    )) {
      created.add(
        NewStatementAccount(
          tempId: accountId,
          account: account,
          initialBalanceMinor: openingBalance(
            account.balanceMinor ?? 0,
            rows.map(
              (StatementRow r) => entryMove(r.entry.amountMinor, r.entry.type),
            ),
          ),
        ),
      );
    } else if (_digitsFor(g, accountId, active) case final String d) {
      digits[accountId] = d;
    }
    for (final StatementRow r in rows) {
      entries.add(
        StatementImportEntry(
          accountId: accountId,
          categoryId: r.categoryId,
          entry: r.entry,
        ),
      );
    }
  }
  return StatementImportBatch(
    accounts: created,
    digits: digits,
    entries: entries,
  );
}

/// Цифры карты для своего счёта [accountId] без цифр; заняты — `null`.
String? _digitsFor(StatementGroup g, int accountId, List<Account> active) {
  final String? card = g.card.lastDigits;
  if (card == null) return null;
  if (active.any((Account a) => a.lastDigits == card)) return null;
  final Account? target = active
      .where((Account a) => a.id == accountId)
      .firstOrNull;
  if (target == null || target.lastDigits != null) return null;
  return card;
}
