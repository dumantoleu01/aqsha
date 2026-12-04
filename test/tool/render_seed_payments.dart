import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/payments/domain/payment_due.dart';
import 'package:aqsha/features/payments/domain/payment_schedule.dart';
import 'package:aqsha/features/payments/domain/payment_timeline.dart';
import 'package:aqsha/features/payments/domain/payments_repository.dart';
import 'package:aqsha/features/payments/domain/recurring_payment.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';

/// Обязательные платежи для «фотоаппарата» (фаза D), как в макете D1, — от
/// [today]: интернет просрочен 3 дня (и есть похожая трата BEELINE —
/// «Это она?»), садик оплачен позавчера, коммуналка через 3 дня, рассрочка
/// Kaspi через 8 дней (6 из 12), iCloud через 16 дней, страховка раз в год.
/// Возвращает id рассрочки — для кадра формы.
Future<int> seedRenderPayments({
  required AppDatabase db,
  required PaymentsRepository payments,
  required TransactionsRepository transactions,
  required DateTime today,
}) async {
  final Map<String, int> cat = <String, int>{
    for (final CategoryRow c in await db.select(db.categories).get())
      if (c.type == EntryType.expense) c.nameRu: c.id,
  };
  final int kaspi = (await db.select(db.accounts).get()).first.id;
  final DateTime start = DateTime(today.year, today.month, today.day - 5);
  int dayIn(int days) =>
      DateTime(today.year, today.month, today.day + days).day;

  Future<int> add(
    String name,
    PaymentKind kind,
    int tenge,
    PaymentSchedule schedule, {
    String? category,
    int? total,
    int paidBefore = 0,
  }) => payments.createPayment(
    RecurringPayment(
      id: 0,
      name: name,
      kind: kind,
      amountMinor: tenge * 100,
      accountId: kaspi,
      categoryId: cat[category],
      schedule: schedule,
      startDate: start,
      totalCount: total,
      paidBeforeCount: paidBefore,
      reminder: PaymentReminder.dayBefore,
    ),
  );

  await add(
    'Интернет Beeline',
    PaymentKind.utility,
    7990,
    PaymentSchedule.monthly(dayIn(-3)),
    category: 'Связь',
  );
  await transactions.createTransaction(
    accountId: kaspi,
    categoryId: cat['Связь'],
    amountMinor: 799000,
    type: EntryType.expense,
    date: DateTime(today.year, today.month, today.day - 3, 11),
    merchant: 'BEELINE',
    source: TransactionSource.autoPush,
  );
  final int kindergarten = await add(
    'Садик «Балапан»',
    PaymentKind.other,
    45000,
    PaymentSchedule.monthly(dayIn(-2)),
    category: 'Дети',
  );
  final RecurringPayment k = (await payments.findPayment(kindergarten))!;
  final PaymentDue paid = PaymentTimeline(
    payment: k,
    marks: const [],
  ).dues.first;
  await payments.pay(
    k,
    paid,
    date: DateTime(today.year, today.month, today.day - 2, 9),
  );
  await add(
    'Коммуналка',
    PaymentKind.utility,
    28700,
    PaymentSchedule.monthly(dayIn(3)),
    category: 'Жильё',
  );
  final int iphone = await add(
    'Kaspi рассрочка iPhone 15',
    PaymentKind.installment,
    41650,
    PaymentSchedule.monthly(dayIn(8)),
    total: 12,
    paidBefore: 6,
  );
  await add(
    'iCloud+ 200 ГБ',
    PaymentKind.subscription,
    1490,
    PaymentSchedule.monthly(dayIn(16)),
    category: 'Развлечения',
  );
  await add(
    'Страховка ОГПО',
    PaymentKind.other,
    18500,
    const PaymentSchedule.yearly(month: 3, day: 5),
  );
  return iphone;
}
