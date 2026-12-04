import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../transactions/domain/transaction_list_item.dart';
import '../../../transactions/domain/transactions_repository.dart';
import '../../domain/payday.dart';
import '../../domain/payday_settings_repository.dart';
import 'payday_state.dart';

/// «Настройки → День зарплаты»: свой день или угаданный по доходам.
@injectable
class PaydayCubit extends Cubit<PaydayState> {
  PaydayCubit(
    this._settings,
    TransactionsRepository transactions, {
    @ignoreParam DateTime Function()? clock,
  }) : super(const PaydayState.loading()) {
    final DateTime today = (clock ?? DateTime.now)();
    _subs.addAll(<StreamSubscription<Object?>>[
      transactions
          .watchTransactionsBetween(
            DateTime(today.year, today.month - 3, today.day),
            DateTime(today.year, today.month, today.day + 1),
          )
          .listen((List<TransactionListItem> t) {
            _guessed = guessPayday(t, today: today);
            _publish();
          }),
      _settings.watch().listen((int? day) {
        _manual = day;
        _manualKnown = true;
        _publish();
      }),
    ]);
  }

  final PaydaySettingsRepository _settings;
  final List<StreamSubscription<Object?>> _subs =
      <StreamSubscription<Object?>>[];
  int? _guessed;
  int? _manual;
  bool _manualKnown = false;

  /// Свой день (1…31) или `null` — угадывать.
  Future<void> setDay(int? day) => _settings.setManualDay(day);

  void _publish() {
    final int? guessed = _guessed;
    if (isClosed || guessed == null || !_manualKnown) return;
    emit(PaydayState.loaded(day: _manual ?? guessed, guessed: _manual == null));
  }

  @override
  Future<void> close() async {
    await Future.wait(_subs.map((StreamSubscription<Object?> s) => s.cancel()));
    return super.close();
  }
}
