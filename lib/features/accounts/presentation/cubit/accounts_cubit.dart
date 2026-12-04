import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/account.dart';
import '../../domain/accounts_repository.dart';
import 'accounts_state.dart';

/// Список счетов: активные и архивные; в архив и обратно.
@injectable
class AccountsCubit extends Cubit<AccountsState> {
  AccountsCubit(this._repo) : super(const AccountsState.loading()) {
    _subscriptions.addAll(<StreamSubscription<List<Account>>>[
      _repo.watchAccounts().listen((List<Account> a) {
        _active = a;
        _publish();
      }),
      _repo.watchArchivedAccounts().listen((List<Account> a) {
        _archived = a;
        _publish();
      }),
    ]);
  }

  final AccountsRepository _repo;
  final List<StreamSubscription<List<Account>>> _subscriptions =
      <StreamSubscription<List<Account>>>[];
  List<Account>? _active;
  List<Account>? _archived;

  Future<void> archive(int id) => _repo.archiveAccount(id);

  Future<void> restore(int id) => _repo.restoreAccount(id);

  void _publish() {
    final List<Account>? active = _active;
    final List<Account>? archived = _archived;
    if (isClosed || active == null || archived == null) return;
    emit(AccountsState.loaded(active, archived: archived));
  }

  @override
  Future<void> close() async {
    await Future.wait(
      _subscriptions.map((StreamSubscription<List<Account>> s) => s.cancel()),
    );
    return super.close();
  }
}
