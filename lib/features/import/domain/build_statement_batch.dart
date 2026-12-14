import '../../accounts/domain/account.dart';
import '../../merchant_rules/domain/merchant_key.dart';
import 'card_target.dart';
import 'find_transfer_counterparts.dart';
import 'opening_balance.dart';
import 'opening_fix.dart';
import 'pair_statement_transfers.dart';
import '../../../core/enums.dart';
import 'statement_group.dart';
import 'statement_import_store.dart';
import 'statement_pairs.dart';
import 'statement_row.dart';

/// Предпросмотр → что записать. Поправка начального остатка — если галочка
/// у неё стоит. Действующая пара с обеими галочками — один
/// перевод со строки списания; строка со связанной записью другого счёта
/// не пишется — запись становится переводом. Новый счёт карты получает начальный остаток,
/// при котором текущий совпадёт с банком (при любых снятых галочках). Свой
/// счёт без цифр получает цифры карты, если они не заняты другим активным
/// счётом или новым счётом этой выписки. Категория, выбранная вручную у
/// обычной операции, — место для «Моих мест». Черновик, который повторяет
/// строка без галочки, подтверждается.
StatementImportBatch buildStatementBatch(
  List<StatementGroup> groups,
  List<Account> active,
) {
  final List<NewStatementAccount> created = <NewStatementAccount>[];
  final Map<int, String> digits = <int, String>{};
  final List<int?> ids = _accountIds(groups);
  final Set<String> planned = _plannedDigits(groups);
  final List<StatementImportEntry> entries = <StatementImportEntry>[];
  final List<StatementTransferLink> links = <StatementTransferLink>[];
  final Map<String, int> places = <String, int>{};
  final List<int> drafts = <int>[];
  for (final (int card, StatementGroup g) in groups.indexed) {
    final int? accountId = ids[card];
    if (accountId == null) continue;
    final List<StatementRow> rows = g.included.toList();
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
    } else if (_digitsFor(g, accountId, active, planned) case final String d) {
      digits[accountId] = d;
    }
    for (final (int row, StatementRow r) in g.rows.indexed) {
      if (g.skipped) continue;
      if (!r.include) {
        if (r.draftId case final int draft) drafts.add(draft);
        continue;
      }
      if (_link(accountId, r) case final StatementTransferLink link) {
        links.add(link);
        continue;
      }
      final StatementRowRef? to = _transferTo(groups, (card: card, row: row));
      if (to == null) {
        entries.add(_entry(accountId, r));
        _addPlace(places, r);
      } else if (r.entry.type == EntryType.expense) {
        entries.add(
          StatementImportEntry(
            accountId: accountId,
            transferAccountId: ids[to.card],
            entry: r.entry,
          ),
        );
      }
    }
  }
  return StatementImportBatch(
    accounts: created,
    digits: digits,
    entries: entries,
    links: links,
    openings: <OpeningFix>[
      for (final StatementGroup g in groups)
        if (g.openingFix case final OpeningFix f when f.apply && !g.skipped) f,
    ],
    places: places,
    drafts: drafts,
  );
}

/// Категория выбрана вручную — место запомнится (одинаковые места: последняя
/// строка важнее).
void _addPlace(Map<String, int> places, StatementRow r) {
  final int? id = r.categoryId;
  if (!r.categoryPicked || id == null) return;
  final String key = MerchantKey.normalize(r.entry.description);
  if (key.isNotEmpty) places[key] = id;
}

/// Строка со связанной записью другого счёта: запись становится переводом.
StatementTransferLink? _link(int accountId, StatementRow r) {
  final StatementCounterpart? other = r.counterpart;
  if (other == null || !r.linked) return null;
  final bool out = r.entry.type == EntryType.expense;
  return StatementTransferLink(
    transactionId: other.transactionId,
    fromAccountId: out ? accountId : other.accountId,
    toAccountId: out ? other.accountId : accountId,
  );
}

/// Счёт каждой карты: свой, временный отрицательный для нового, `null` —
/// «Не импортировать».
List<int?> _accountIds(List<StatementGroup> groups) {
  int next = 0;
  return <int?>[
    for (final StatementGroup g in groups)
      switch (g.target) {
        ExistingCardAccount(:final int accountId) => accountId,
        CreateCardAccount() => -(++next),
        SkipCard() => null,
      },
  ];
}

/// Вторая сторона перевода, если пара действует и у неё тоже галочка.
StatementRowRef? _transferTo(List<StatementGroup> groups, StatementRowRef ref) {
  final StatementRowRef? partner = activePartner(groups, ref);
  if (partner == null) return null;
  return groups[partner.card].rows[partner.row].include ? partner : null;
}

StatementImportEntry _entry(int accountId, StatementRow r) =>
    StatementImportEntry(
      accountId: accountId,
      categoryId: r.categoryId,
      entry: r.entry,
    );

/// Цифры новых счетов выписки (их могли поправить в «Изменить»).
Set<String> _plannedDigits(List<StatementGroup> groups) => <String>{
  for (final StatementGroup g in groups)
    if (g.target case CreateCardAccount(:final PlannedStatementAccount account))
      if (account.lastDigits case final String d) d,
};

/// Цифры карты для своего счёта [accountId] без цифр; заняты активным
/// счётом или новым счётом выписки ([planned]) — `null`.
String? _digitsFor(
  StatementGroup g,
  int accountId,
  List<Account> active,
  Set<String> planned,
) {
  final String? card = g.card.lastDigits;
  if (card == null || planned.contains(card)) return null;
  if (active.any((Account a) => a.lastDigits == card)) return null;
  final Account? target = active
      .where((Account a) => a.id == accountId)
      .firstOrNull;
  if (target == null || target.lastDigits != null) return null;
  return card;
}
