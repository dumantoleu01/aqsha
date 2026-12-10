import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../../core/money/money.dart';
import '../../domain/account.dart';
import '../../domain/account_usage.dart';
import '../../domain/accounts_repository.dart';
import 'account_form_state.dart';

/// Форма счёта: новый или правка, в архив и обратно, удаление.
@injectable
class AccountFormCubit extends Cubit<AccountFormState> {
  AccountFormCubit(this._repo) : super(const AccountFormState.loading());

  final AccountsRepository _repo;

  /// [accountId] — правка этого счёта (в том числе архивного).
  Future<void> load({int? accountId}) async {
    if (accountId == null) {
      return _emit(const AccountFormState.ready(type: AccountType.cash));
    }
    final Account? account = await _repo.findAccount(accountId);
    _emit(
      account == null
          ? const AccountFormState.notFound()
          : AccountFormState.ready(original: account, type: account.type),
    );
  }

  void setType(AccountType type) {
    final AccountFormState s = state;
    if (s is AccountFormReady) emit(s.copyWith(type: type));
  }

  /// Пустой остаток — ноль; пустые цифры — без цифр.
  Future<void> save({
    required String name,
    required String balanceText,
    String digitsText = '',
  }) async {
    final AccountFormState s = state;
    if (s is! AccountFormReady || s.saving) return;
    final String trimmed = name.trim();
    final String digits = digitsText.trim();
    final AccountFormReady checked = s.copyWith(
      nameMissing: trimmed.isEmpty,
      digitsProblem: digits.isEmpty || isLastDigits(digits)
          ? null
          : AccountDigitsProblem.short,
      digitsOwner: null,
    );
    if (checked.nameMissing || checked.digitsProblem != null) {
      return emit(checked);
    }
    final Account? owner = digits.isEmpty
        ? null
        : await _repo.findByLastDigits(digits);
    if (owner != null && owner.id != s.original?.id) {
      return _emit(
        checked.copyWith(
          digitsProblem: AccountDigitsProblem.taken,
          digitsOwner: owner.name,
        ),
      );
    }
    emit(checked.copyWith(saving: true));
    await _write(
      s,
      name: trimmed,
      balance: Money.tryParse(balanceText)?.minorUnits ?? 0,
      digits: digits.isEmpty ? null : digits,
    );
    _emit(const AccountFormState.done());
  }

  Future<void> _write(
    AccountFormReady s, {
    required String name,
    required int balance,
    required String? digits,
  }) async {
    final Account? original = s.original;
    if (original == null) {
      await _repo.createAccount(
        name: name,
        type: s.type,
        currency: 'KZT',
        initialBalanceMinor: balance,
        lastDigits: digits,
      );
      return;
    }
    await _repo.updateAccount(
      original.copyWith(
        name: name,
        type: s.type,
        initialBalanceMinor: balance,
        lastDigits: digits,
      ),
    );
  }

  Future<void> archive() => _apply(_repo.archiveAccount);

  Future<void> restore() => _apply(_repo.restoreAccount);

  /// Что удалится и на какой счёт уйдут платежи (первый другой активный);
  /// у нового счёта — `null`.
  Future<AccountRemoval?> removal() async {
    final AccountFormState s = state;
    final Account? original = s is AccountFormReady ? s.original : null;
    if (original == null) return null;
    final List<Account> active = await _repo.watchAccounts().first;
    return (
      usage: await _repo.accountUsage(original.id),
      heir: active.where((Account a) => a.id != original.id).firstOrNull,
    );
  }

  /// Удаляет счёт; платежи — на [heirId].
  Future<void> delete({required int heirId}) =>
      _apply((int id) => _repo.deleteAccount(id, heirId: heirId));

  Future<void> _apply(Future<void> Function(int id) action) async {
    final AccountFormState s = state;
    if (s is! AccountFormReady) return;
    final Account? original = s.original;
    if (original == null) return;
    await action(original.id);
    _emit(const AccountFormState.done());
  }

  void _emit(AccountFormState next) {
    if (!isClosed) emit(next);
  }
}
