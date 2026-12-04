import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../../core/money/money.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../domain/transaction.dart';
import '../../domain/transaction_input.dart';
import '../../domain/transactions_repository.dart';
import 'transaction_form_state.dart';

/// Форма операции: новая или правка (расход, доход, перевод), проверка,
/// сохранение и удаление.
@injectable
class TransactionFormCubit extends Cubit<TransactionFormState> {
  TransactionFormCubit(
    this._transactions,
    this._accounts,
    this._categories, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(const TransactionFormState.loading());

  final TransactionsRepository _transactions;
  final AccountsRepository _accounts;
  final CategoriesRepository _categories;
  final DateTime Function() _clock;

  /// [transactionId] — правка этой операции; `null` — новая.
  Future<void> load({int? transactionId}) async {
    final List<Account> accounts = await _accounts.watchAccounts().first;
    final List<Category> categories = await _categories.watchCategories().first;
    if (transactionId == null) {
      return _emitReady(
        TransactionInput(
          type: EntryType.expense,
          date: _clock(),
          accountId: accounts.firstOrNull?.id,
        ),
        accounts: accounts,
        categories: categories,
      );
    }
    final Transaction? original = await _transactions.findById(transactionId);
    if (original == null) {
      if (!isClosed) emit(const TransactionFormState.notFound());
      return;
    }
    _emitReady(
      TransactionInput.of(original),
      original: original,
      accounts: await _withArchived(accounts, original),
      categories: await _withArchivedCategory(categories, original.categoryId),
    );
  }

  void setType(EntryType type) => _update((TransactionInput i) {
    final int? to = type == EntryType.transfer
        ? i.transferAccountId ?? _otherAccountId(i.accountId)
        : i.transferAccountId;
    return i.copyWith(type: type, transferAccountId: to, categoryId: null);
  });

  /// Со счёта; если он же был получателем перевода — счета меняются местами.
  void setAccount(int id) => _update(
    (TransactionInput i) => i.copyWith(
      accountId: id,
      transferAccountId: i.transferAccountId == id
          ? i.accountId
          : i.transferAccountId,
    ),
  );

  void setTransferAccount(int id) =>
      _update((TransactionInput i) => i.copyWith(transferAccountId: id));

  void setCategory(int id) =>
      _update((TransactionInput i) => i.copyWith(categoryId: id));

  /// Сумма по мере ввода — для остатков «после» у перевода.
  void setAmountText(String text) => _update(
    (TransactionInput i) =>
        i.copyWith(amountMinor: Money.tryParse(text)?.minorUnits ?? 0),
  );

  /// День операции (любой прошлый); время суток сохраняется.
  void setDay(DateTime day) => _update((TransactionInput i) => i.withDay(day));

  Future<void> save({required String amountText, required String note}) async {
    final TransactionFormState current = state;
    if (current is! TransactionFormReady || current.saving) return;
    final String trimmed = note.trim();
    final TransactionInput input = current.input.copyWith(
      amountMinor: Money.tryParse(amountText)?.minorUnits ?? 0,
      note: trimmed.isEmpty ? null : trimmed,
    );
    final TransactionInputError? error = input.validate();
    if (error != null) {
      emit(current.copyWith(input: input, error: error));
      return;
    }
    emit(current.copyWith(input: input, error: null, saving: true));
    final Transaction? original = current.original;
    if (original == null) {
      await _create(input);
    } else {
      await _transactions.updateTransaction(input.applyTo(original));
    }
    if (!isClosed) emit(const TransactionFormState.done());
  }

  Future<void> delete() async {
    final TransactionFormState current = state;
    if (current is! TransactionFormReady) return;
    final Transaction? original = current.original;
    if (original == null) return;
    await _transactions.deleteTransaction(original.id);
    if (!isClosed) emit(const TransactionFormState.done());
  }

  Future<void> _create(TransactionInput input) =>
      _transactions.createTransaction(
        accountId: input.accountId!,
        categoryId: input.isTransfer ? null : input.categoryId,
        transferAccountId: input.isTransfer ? input.transferAccountId : null,
        amountMinor: input.amountMinor,
        type: input.type,
        date: input.date,
        note: input.note,
      );

  void _update(TransactionInput Function(TransactionInput) change) {
    final TransactionFormState current = state;
    if (current is! TransactionFormReady) return;
    emit(current.copyWith(input: change(current.input), error: null));
  }

  void _emitReady(
    TransactionInput input, {
    required List<Account> accounts,
    required List<Category> categories,
    Transaction? original,
  }) {
    if (isClosed) return;
    emit(
      TransactionFormState.ready(
        input: input,
        accounts: accounts,
        categories: categories,
        original: original,
      ),
    );
  }

  int? _otherAccountId(int? accountId) {
    final TransactionFormState current = state;
    if (current is! TransactionFormReady) return null;
    return current.accounts
        .where((Account a) => a.id != accountId)
        .firstOrNull
        ?.id;
  }

  /// Архивные счета операции остаются в выборе — правка их не теряет.
  Future<List<Account>> _withArchived(
    List<Account> active,
    Transaction t,
  ) async {
    final List<Account> result = <Account>[...active];
    for (final int? id in <int?>{t.accountId, t.transferAccountId}) {
      if (id == null || result.any((Account a) => a.id == id)) continue;
      final Account? archived = await _accounts.findAccount(id);
      if (archived != null) result.add(archived);
    }
    return result;
  }

  Future<List<Category>> _withArchivedCategory(
    List<Category> active,
    int? categoryId,
  ) async {
    if (categoryId == null || active.any((Category c) => c.id == categoryId)) {
      return active;
    }
    final Category? archived = await _categories.findCategory(categoryId);
    return archived == null ? active : <Category>[...active, archived];
  }
}
