// Общие перечисления (хранятся в БД как индекс — НЕ переставлять значения!).

/// Доход, расход или перевод между своими счетами. Категории — только
/// доход или расход; перевод (`transfer`) — только у операций, в доходы и
/// расходы он не входит.
enum EntryType { income, expense, transfer }

/// Тип счёта.
enum AccountType { cash, card, savings }

/// Период бюджета.
enum BudgetPeriod { week, month }

/// Откуда появилась операция.
/// `walletPay` — автозапись Apple Pay на iPhone (триггер «Кошелёк»).
enum TransactionSource { manual, autoPush, import, walletPay }

/// Статус операции (черновик из автозахвата ждёт подтверждения).
enum TransactionStatus { confirmed, draft }

/// Вид обязательного платежа.
enum PaymentKind { installment, loan, subscription, utility, other }

/// Как часто обязательный платёж: каждый месяц в день N, каждую неделю в
/// день недели или раз в год в дату.
enum PaymentFrequency { monthly, weekly, yearly }

/// Когда напомнить о платеже: не напоминать, в сам день, за 1 или 3 дня.
enum PaymentReminder { off, sameDay, dayBefore, threeDaysBefore }
