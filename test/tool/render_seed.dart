import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/domain/accounts_repository.dart';
import 'package:aqsha/features/budgets/domain/budgets_repository.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';

import 'render_seed_history.dart';

/// Трата сида: категория (русское имя по умолчанию), сумма в тенге, место,
/// заметка и источник.
typedef _Spend = ({
  String category,
  int tenge,
  String merchant,
  String? note,
  TransactionSource source,
});

_Spend _s(
  String category,
  int tenge,
  String merchant, {
  String? note,
  TransactionSource source = TransactionSource.manual,
}) => (
  category: category,
  tenge: tenge,
  merchant: merchant,
  note: note,
  source: source,
);

const TransactionSource _applePay = TransactionSource.walletPay;

/// Траты по дням месяца: 1-е число — [0], 2-е — [1] … По кругу, если
/// дней больше. Суммы — как в макете: продукты, кафе, такси, аптека.
final List<List<_Spend>> _daily = <List<_Spend>>[
  <_Spend>[
    _s('Жильё', 120000, 'Аренда'),
    _s('Продукты', 7990, 'SMALL', source: _applePay),
  ],
  <_Spend>[
    _s(
      'Транспорт',
      1890,
      'Yandex Go',
      note: 'такси до работы',
      source: _applePay,
    ),
    _s(
      'Кафе и рестораны',
      1250,
      'Coffee Boom',
      source: TransactionSource.autoPush,
    ),
  ],
  <_Spend>[
    _s('Продукты', 12400, 'MAGNUM', source: _applePay),
    _s('Здоровье', 4300, 'Europharma'),
  ],
  <_Spend>[
    _s('Продукты', 3500, 'MAGNUM', source: _applePay),
    _s('Транспорт', 2100, 'Yandex Go', note: 'такси домой', source: _applePay),
    _s(
      'Кафе и рестораны',
      1250,
      'Coffee Boom',
      source: TransactionSource.autoPush,
    ),
  ],
  <_Spend>[_s('Подарки', 5000, 'Айгерим С.', note: 'на день рождения')],
  <_Spend>[
    _s('Кафе и рестораны', 8600, 'Del Papa', source: _applePay),
    _s('Продукты', 6100, 'Galmart', source: _applePay),
  ],
  <_Spend>[_s('Одежда', 24900, 'LC Waikiki', source: _applePay)],
];

/// Данные для рендера: два счёта, зарплата 1-го числа, траты с 1-го числа
/// по [today] включительно, перевод сегодня утром, общий бюджет месяца,
/// бюджеты категорий (месячные и недельный) и полгода прошлых месяцев.
Future<void> seedRenderData({
  required AppDatabase db,
  required AccountsRepository accounts,
  required TransactionsRepository transactions,
  required BudgetsRepository budgets,
  required DateTime today,
}) async {
  final Map<String, int> cat = <String, int>{
    for (final CategoryRow c in await db.select(db.categories).get())
      if (c.type == EntryType.expense || c.nameRu == 'Зарплата') c.nameRu: c.id,
  };
  final int kaspi = await accounts.createAccount(
    name: 'Kaspi Gold',
    type: AccountType.card,
    currency: 'KZT',
    initialBalanceMinor: 18000000,
  );
  final int cash = await accounts.createAccount(
    name: 'Наличные',
    type: AccountType.cash,
    currency: 'KZT',
    initialBalanceMinor: 2500000,
  );

  Future<void> add(DateTime date, _Spend s, EntryType type) =>
      transactions.createTransaction(
        accountId: kaspi,
        categoryId: cat[s.category],
        amountMinor: s.tenge * 100,
        type: type,
        date: date,
        merchant: s.merchant,
        note: s.note,
        source: s.source,
      );

  await add(
    DateTime(today.year, today.month, 1, 9),
    _s('Зарплата', 450000, 'ТОО «Работа»'),
    EntryType.income,
  );
  for (int day = 1; day <= today.day; day++) {
    final List<_Spend> spends = _daily[(day - 1) % _daily.length];
    for (int i = 0; i < spends.length; i++) {
      await add(
        DateTime(today.year, today.month, day, 10 + i * 3),
        spends[i],
        EntryType.expense,
      );
    }
  }
  // Перевод между своими счетами: не расход и не доход.
  await transactions.createTransaction(
    accountId: kaspi,
    transferAccountId: cash,
    amountMinor: 2000000,
    type: EntryType.transfer,
    date: DateTime(today.year, today.month, today.day, 8),
    note: 'на мелочи',
  );
  await seedPastMonths(
    (DateTime date, String category, int tenge, String merchant, EntryType t) =>
        add(date, _s(category, tenge, merchant), t),
    today,
  );
  // Поиск «такси» по нескольким месяцам.
  for (final (int day, int tenge, String note) in <(int, int, String)>[
    (28, 1650, 'такси до работы'),
    (27, 2300, 'такси на вокзал'),
  ]) {
    await add(
      DateTime(today.year, today.month - 1, day, 8),
      _s('Транспорт', tenge, 'Yandex Go', note: note, source: _applePay),
      EntryType.expense,
    );
  }

  // Общий бюджет месяца — для «Отчётов → Бюджеты» и темпа на главной.
  await budgets.saveOverallBudget(limitMinor: 30000000);
  await budgets.createBudget(
    categoryId: cat['Продукты']!,
    period: BudgetPeriod.month,
    limitMinor: 20000000,
  );
  await budgets.createBudget(
    categoryId: cat['Кафе и рестораны']!,
    period: BudgetPeriod.month,
    limitMinor: 4000000,
  );
  await budgets.createBudget(
    categoryId: cat['Жильё']!,
    period: BudgetPeriod.month,
    limitMinor: 12000000,
  );
  await budgets.createBudget(
    categoryId: cat['Транспорт']!,
    period: BudgetPeriod.week,
    limitMinor: 700000,
  );
}
