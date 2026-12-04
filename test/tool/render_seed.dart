import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/accounts/domain/accounts_repository.dart';
import 'package:aqsha/features/budgets/domain/budgets_repository.dart';
import 'package:aqsha/features/transactions/domain/transactions_repository.dart';

/// Трата сида: категория (русское имя по умолчанию), сумма в тенге, место.
typedef _Spend = ({String category, int tenge, String merchant});

/// Траты по дням месяца: 1-е число — [0], 2-е — [1] … По кругу, если
/// дней больше. Суммы — как в макете: продукты, кафе, такси, аптека.
const List<List<_Spend>> _daily = <List<_Spend>>[
  <_Spend>[
    (category: 'Жильё', tenge: 120000, merchant: 'Аренда'),
    (category: 'Продукты', tenge: 7990, merchant: 'SMALL'),
  ],
  <_Spend>[
    (category: 'Транспорт', tenge: 1890, merchant: 'Yandex Go'),
    (category: 'Кафе и рестораны', tenge: 1250, merchant: 'Coffee Boom'),
  ],
  <_Spend>[
    (category: 'Продукты', tenge: 12400, merchant: 'MAGNUM'),
    (category: 'Здоровье', tenge: 4300, merchant: 'Europharma'),
  ],
  <_Spend>[
    (category: 'Продукты', tenge: 3500, merchant: 'MAGNUM'),
    (category: 'Транспорт', tenge: 1890, merchant: 'Yandex Go'),
    (category: 'Кафе и рестораны', tenge: 1250, merchant: 'Coffee Boom'),
  ],
  <_Spend>[(category: 'Подарки', tenge: 5000, merchant: 'Айгерим С.')],
  <_Spend>[
    (category: 'Кафе и рестораны', tenge: 8600, merchant: 'Del Papa'),
    (category: 'Продукты', tenge: 6100, merchant: 'Galmart'),
  ],
  <_Spend>[(category: 'Одежда', tenge: 24900, merchant: 'LC Waikiki')],
];

/// Данные для рендера: два счёта, зарплата 1-го числа, траты с 1-го числа
/// по [today] включительно, перевод сегодня утром, бюджеты (месячные и
/// недельный) и траты прошлого месяца.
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
      );

  await add(DateTime(today.year, today.month, 1, 9), (
    category: 'Зарплата',
    tenge: 450000,
    merchant: 'ТОО «Работа»',
  ), EntryType.income);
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
  // Прошлый месяц — для темпа без бюджетов (здесь бюджеты есть).
  await add(DateTime(today.year, today.month - 1, 15, 12), (
    category: 'Продукты',
    tenge: 310000,
    merchant: 'MAGNUM',
  ), EntryType.expense);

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
