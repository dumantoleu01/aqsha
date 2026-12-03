import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../domain/capture_bank_source.dart';
import '../../domain/source_accounts_repository.dart';
import 'capture_sources_state.dart';

/// Мастер, шаг 4: какой счёт для какой карты/банка.
@injectable
class CaptureSourcesCubit extends Cubit<CaptureSourcesState> {
  CaptureSourcesCubit(this._accounts, this._sources)
    : super(const CaptureSourcesState.loading()) {
    _load();
  }

  final AccountsRepository _accounts;
  final SourceAccountsRepository _sources;

  Future<void> assign(CaptureBankSource bank, int accountId) async {
    for (final String key in bank.sourceKeys) {
      await _sources.save(sourceKey: key, accountId: accountId);
    }
    final CaptureSourcesState current = state;
    if (isClosed || current is! CaptureSourcesLoaded) return;
    emit(
      current.copyWith(
        assigned: <CaptureBankSource, int?>{
          ...current.assigned,
          bank: accountId,
        },
      ),
    );
  }

  Future<void> _load() async {
    final List<Account> accounts = await _accounts.watchAccounts().first;
    final Map<CaptureBankSource, int?> assigned = <CaptureBankSource, int?>{
      for (final CaptureBankSource bank in CaptureBankSource.values)
        bank: await _sources.findAccountId(bank.sourceKeys.first),
    };
    if (isClosed) return;
    emit(CaptureSourcesState.loaded(accounts: accounts, assigned: assigned));
  }
}
