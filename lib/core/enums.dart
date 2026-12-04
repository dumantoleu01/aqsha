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
