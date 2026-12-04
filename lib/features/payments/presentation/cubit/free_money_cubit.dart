import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../../transactions/domain/transaction_list_item.dart';
import '../../../transactions/domain/transactions_repository.dart';
import '../../domain/free_until_payday.dart';
import '../../domain/payday.dart';
import '../../domain/payday_settings_repository.dart';
import '../../domain/payment_mark.dart';
import '../../domain/payment_timeline.dart';
import '../../domain/payments_overview.dart';
import '../../domain/payments_repository.dart';
import '../../domain/recurring_payment.dart';
import 'free_money_state.dart';

/// Главная: «Свободно до зарплаты» — наличные и карты (без накоплений)
/// минус неоплаченные платежи до дня зарплаты — и ближайшие платежи.
/// День зарплаты — свой из настроек или угаданный по доходам за 3 месяца.
@injectable
class FreeMoneyCubit extends Cubit<FreeMoneyState> {
  FreeMoneyCubit(
    AccountsRepository accounts,
    PaymentsRepository payments,
    TransactionsRepository transactions,
    CategoriesRepository categories,
    PaydaySettingsRepository payday, {
    @ignoreParam DateTime Function()? clock,
  }) : _today = (clock ?? DateTime.now)(),
       super(const FreeMoneyState.loading()) {
    _subs.addAll(<StreamSubscription<Object?>>[
      accounts.watchAccounts().listen((List<Account> a) {
        _balance = <Account>[
          for (final Account x in a)
            if (x.type != AccountType.savings) x,
        ].fold<int>(0, (int sum, Account x) => sum + x.balanceMinor);
        _publish();
      }),
      payments.watchPayments().listen((List<RecurringPayment> p) {
        _payments = p;
        _publish();
      }),
      payments.watchMarks().listen((List<PaymentMark> m) {
        _marks = m;
        _publish();
      }),
      transactions
          .watchTransactionsBetween(
            DateTime(_today.year, _today.month - 3, _today.day),
            DateTime(_today.year, _today.month, _today.day + 1),
          )
          .listen((List<TransactionListItem> t) {
            _guessed = guessPayday(t, today: _today);
            _publish();
          }),
      payday.watch().listen((int? day) {
        _manualDay = day;
        _manualKnown = true;
        _publish();
      }),
      categories.watchCategories(type: EntryType.expense).listen((
        List<Category> c,
      ) {
        _categories = <int, Category>{for (final Category x in c) x.id: x};
        _publish();
      }),
    ]);
  }

  /// Сколько ближайших платежей показать на главной.
  static const int upcomingCount = 3;

  final DateTime _today;
  final List<StreamSubscription<Object?>> _subs =
      <StreamSubscription<Object?>>[];

  int? _balance;
  List<RecurringPayment>? _payments;
  List<PaymentMark>? _marks;
  int? _guessed;
  int? _manualDay;
  bool _manualKnown = false;
  Map<int, Category>? _categories;

  void _publish() {
    final int? balance = _balance;
    final List<RecurringPayment>? payments = _payments;
    final List<PaymentMark>? marks = _marks;
    final int? guessed = _guessed;
    final Map<int, Category>? categories = _categories;
    if (isClosed || balance == null || payments == null || marks == null) {
      return;
    }
    if (guessed == null || categories == null || !_manualKnown) return;
    final List<PaymentTimeline> timelines = PaymentTimeline.all(
      payments,
      marks,
    );
    emit(
      FreeMoneyState.loaded(
        free: FreeUntilPayday.compute(
          today: _today,
          payday: nextPayday(_manualDay ?? guessed, _today),
          balanceMinor: balance,
          timelines: timelines,
        ),
        upcoming: soonDues(timelines, _today).take(upcomingCount).toList(),
        paydayGuessed: _manualDay == null,
        hasPayments: payments.isNotEmpty,
        categories: categories,
      ),
    );
  }

  @override
  Future<void> close() async {
    await Future.wait(_subs.map((StreamSubscription<Object?> s) => s.cancel()));
    return super.close();
  }
}
