import 'card_target.dart';
import 'opening_fix.dart';
import 'parsed_entry.dart';

/// Строка выписки, которую записываем: в какой счёт и с какой категорией.
/// Отрицательный номер счёта — новый счёт [NewStatementAccount.tempId].
/// С [transferAccountId] — перевод между своими счетами (строка списания,
/// без категории).
class StatementImportEntry {
  const StatementImportEntry({
    required this.accountId,
    required this.entry,
    this.categoryId,
    this.transferAccountId,
  });

  final int accountId;
  final int? categoryId;
  final ParsedEntry entry;
  final int? transferAccountId;

  bool get isTransfer => transferAccountId != null;
}

/// Счёт, который создаётся вместе с операциями выписки.
class NewStatementAccount {
  const NewStatementAccount({
    required this.tempId,
    required this.account,
    required this.initialBalanceMinor,
  });

  /// Отрицательный: так на него ссылаются операции, пока он не записан.
  final int tempId;
  final PlannedStatementAccount account;

  /// Начальный остаток: после записи текущий совпадёт с банком.
  final int initialBalanceMinor;
}

/// Уже записанная операция [transactionId] становится переводом с
/// [fromAccountId] на [toAccountId] (номера счетов — как у
/// [StatementImportEntry]).
class StatementTransferLink {
  const StatementTransferLink({
    required this.transactionId,
    required this.fromAccountId,
    required this.toAccountId,
  });

  final int transactionId;
  final int fromAccountId;
  final int toAccountId;
}

/// Что записать одной транзакцией: новые счета, цифры карт у выбранных
/// счетов без цифр, операции, записи других счетов, ставшие переводами,
/// поправки начального остатка своих счетов, места для «Моих мест» и
/// черновики автозаписи, которые подтвердила выписка.
class StatementImportBatch {
  const StatementImportBatch({
    this.accounts = const <NewStatementAccount>[],
    this.digits = const <int, String>{},
    required this.entries,
    this.links = const <StatementTransferLink>[],
    this.openings = const <OpeningFix>[],
    this.places = const <String, int>{},
    this.drafts = const <int>[],
  });

  final List<NewStatementAccount> accounts;

  /// Номер счёта → последние цифры карты.
  final Map<int, String> digits;
  final List<StatementImportEntry> entries;
  final List<StatementTransferLink> links;

  /// Начальный остаток считается заново при записи — после операций и
  /// переводов, чтобы остаток на начало выписки совпал с банком.
  final List<OpeningFix> openings;

  /// Категория, выбранная в предпросмотре вручную: ключ продавца
  /// (`MerchantKey.normalize`) → id — запоминается в «Моих местах».
  final Map<String, int> places;

  /// Id черновиков, которые станут подтверждёнными записями.
  final List<int> drafts;

  /// Переводы: новые и из уже записанных операций.
  int get transferCount =>
      entries.where((StatementImportEntry e) => e.isTransfer).length +
      links.length;

  int get operationCount =>
      entries.where((StatementImportEntry e) => !e.isTransfer).length;

  bool get isEmpty =>
      entries.isEmpty && links.isEmpty && openings.isEmpty && drafts.isEmpty;
}

/// Запись выписки одной транзакцией базы: или всё, или ничего.
abstract interface class StatementImportStore {
  /// Записывает [batch] (операции — с хэшем строки и источником
  /// «Выписка»); возвращает число записанных операций.
  Future<int> save(StatementImportBatch batch);
}
