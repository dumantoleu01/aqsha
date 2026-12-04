import 'payment_due.dart';
import 'payment_mark.dart';
import 'recurring_payment.dart';

/// Обязательные платежи и отметки об оплате.
abstract interface class PaymentsRepository {
  /// Активные платежи (без архива), по порядку создания.
  Stream<List<RecurringPayment>> watchPayments();

  Stream<List<RecurringPayment>> watchArchivedPayments();

  /// Все отметки «оплачено».
  Stream<List<PaymentMark>> watchMarks();

  /// Платёж по id, в том числе архивный; `null` — нет такого.
  Future<RecurringPayment?> findPayment(int id);

  /// Новый платёж (id в [payment] не важен); возвращает id.
  Future<int> createPayment(RecurringPayment payment);

  /// Сохраняет всё, кроме архивности.
  Future<void> updatePayment(RecurringPayment payment);

  Future<void> archivePayment(int id);

  Future<void> restorePayment(int id);

  /// «Оплатить»: операция-расход с суммой, счётом и категорией платежа
  /// (заметка — название) датой [date] и отметка [due] — одним действием.
  /// Уже отмечен — возвращает прежнюю отметку, новой операции нет.
  Future<PaymentMark> pay(
    RecurringPayment payment,
    PaymentDue due, {
    required DateTime date,
  });

  /// «Это она»: отметка [due] уже записанной операцией [transactionId].
  Future<PaymentMark> link(PaymentDue due, int transactionId);

  /// Снимает отметку; [deleteTransaction] — удалить и её операцию (отмена
  /// «Оплатить»).
  Future<void> removeMark(PaymentMark mark, {bool deleteTransaction = false});
}
