import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../../core/money/money.dart';
import '../../../accounts/domain/account.dart';
import '../../../accounts/domain/accounts_repository.dart';
import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../domain/payment_input.dart';
import '../../domain/payment_mark.dart';
import '../../domain/payment_schedule.dart';
import '../../domain/payments_repository.dart';
import '../../domain/recurring_payment.dart';
import '../../domain/reminder_scheduler.dart';
import 'payment_form_state.dart';

/// Форма платежа: новый или правка, проверка, сохранение, архив. Перед
/// первым напоминанием — пояснение и системный запрос уведомлений.
@injectable
class PaymentFormCubit extends Cubit<PaymentFormState> {
  PaymentFormCubit(
    this._payments,
    this._accounts,
    this._categories,
    this._scheduler, {
    @ignoreParam DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       super(const PaymentFormState.loading());

  final PaymentsRepository _payments;
  final AccountsRepository _accounts;
  final CategoriesRepository _categories;
  final ReminderScheduler _scheduler;
  final DateTime Function() _clock;

  /// Сохранение, отложенное до ответа про уведомления.
  ({String name, String amountText})? _pendingSave;

  /// [paymentId] — правка этого платежа; `null` — новый.
  Future<void> load({int? paymentId}) async {
    final List<Account> accounts = await _accounts.watchAccounts().first;
    final List<Category> categories = await _categories
        .watchCategories(type: EntryType.expense)
        .first;
    if (paymentId == null) {
      return _emit(
        PaymentFormState.ready(
          input: PaymentInput.fresh(
            today: _clock(),
            accountId: accounts.firstOrNull?.id,
          ),
          accounts: accounts,
          categories: categories,
        ),
      );
    }
    final RecurringPayment? p = await _payments.findPayment(paymentId);
    if (p == null) return _emit(const PaymentFormState.notFound());
    final int marks = (await _payments.watchMarks().first)
        .where((PaymentMark m) => m.paymentId == p.id)
        .length;
    final Account? own = accounts.any((Account a) => a.id == p.accountId)
        ? null
        : await _accounts.findAccount(p.accountId);
    _emit(
      PaymentFormState.ready(
        original: p,
        input: PaymentInput.of(p, markCount: marks),
        accounts: <Account>[...accounts, ?own],
        categories: categories,
        markCount: marks,
      ),
    );
  }

  void setKind(PaymentKind kind) =>
      _update((PaymentInput i) => i.withKind(kind));

  void setAccount(int id) =>
      _update((PaymentInput i) => i.copyWith(accountId: id));

  void setCategory(int? id) =>
      _update((PaymentInput i) => i.copyWith(categoryId: id));

  void setSchedule(PaymentSchedule s) =>
      _update((PaymentInput i) => i.copyWith(schedule: s));

  void setStartDate(DateTime d) => _update(
    (PaymentInput i) => i.copyWith(startDate: DateTime(d.year, d.month, d.day)),
  );

  /// Всего платежей: не меньше оплаченных и не меньше 1.
  void setTotalCount(int n) => _update((PaymentInput i) {
    final int min = i.paidCount < 1 ? 1 : i.paidCount;
    return i.copyWith(totalCount: n < min ? min : n);
  });

  /// Уже оплачено: от отмеченных в Aqsha до всего платежей.
  void setPaidCount(int n) {
    final PaymentFormState s = state;
    if (s is! PaymentFormReady) return;
    final int total = s.input.totalCount ?? n;
    final int max = total < s.markCount ? s.markCount : total;
    _update(
      (PaymentInput i) => i.copyWith(paidCount: n.clamp(s.markCount, max)),
    );
  }

  /// Напоминание; включили — проверить разрешение на уведомления.
  Future<void> setReminder(PaymentReminder r) async {
    _update((PaymentInput i) => i.copyWith(reminder: r));
    if (r == PaymentReminder.off) return _patch(notificationsOff: false);
    await _checkPermission();
  }

  /// Ответ на пояснение: [allow] — системный запрос.
  Future<void> answerPermission({required bool allow}) async {
    final bool granted = allow && await _scheduler.requestPermission();
    _patch(askPermission: false, notificationsOff: !granted);
    final ({String name, String amountText})? pending = _pendingSave;
    _pendingSave = null;
    if (pending != null) {
      await save(name: pending.name, amountText: pending.amountText);
    }
  }

  Future<void> save({required String name, required String amountText}) async {
    final PaymentFormState s = state;
    if (s is! PaymentFormReady || s.saving) return;
    final int amount = Money.tryParse(amountText)?.minorUnits ?? 0;
    final PaymentInputError? error = s.input.validate(
      name: name,
      amountMinor: amount,
    );
    if (error != null) return emit(s.copyWith(error: error));
    if (s.input.reminder != PaymentReminder.off &&
        !s.notificationsOff &&
        await _scheduler.permission() == ReminderPermission.notAsked) {
      _pendingSave = (name: name, amountText: amountText);
      return emit(s.copyWith(error: null, askPermission: true));
    }
    emit(s.copyWith(error: null, saving: true));
    final RecurringPayment payment = s.input.toPayment(
      id: s.original?.id ?? 0,
      name: name,
      amountMinor: amount,
      markCount: s.markCount,
      isArchived: s.original?.isArchived ?? false,
    );
    if (s.original == null) {
      await _payments.createPayment(payment);
    } else {
      await _payments.updatePayment(payment);
    }
    _emit(const PaymentFormState.done());
  }

  Future<void> archive() => _apply(_payments.archivePayment);

  Future<void> restore() => _apply(_payments.restorePayment);

  Future<void> _apply(Future<void> Function(int id) action) async {
    final PaymentFormState s = state;
    final RecurringPayment? original = s is PaymentFormReady
        ? s.original
        : null;
    if (original == null) return;
    await action(original.id);
    _emit(const PaymentFormState.done());
  }

  Future<void> _checkPermission() async {
    switch (await _scheduler.permission()) {
      case ReminderPermission.granted:
        _patch(notificationsOff: false);
      case ReminderPermission.denied:
        _patch(notificationsOff: true);
      case ReminderPermission.notAsked:
        _patch(askPermission: true);
    }
  }

  void _update(PaymentInput Function(PaymentInput) change) {
    final PaymentFormState s = state;
    if (s is PaymentFormReady) emit(s.copyWith(input: change(s.input)));
  }

  void _patch({bool? askPermission, bool? notificationsOff}) {
    final PaymentFormState s = state;
    if (s is! PaymentFormReady || isClosed) return;
    emit(
      s.copyWith(
        askPermission: askPermission ?? s.askPermission,
        notificationsOff: notificationsOff ?? s.notificationsOff,
      ),
    );
  }

  void _emit(PaymentFormState next) {
    if (!isClosed) emit(next);
  }
}
