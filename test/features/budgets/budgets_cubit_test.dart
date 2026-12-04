import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/budgets/domain/budget_progress.dart';
import 'package:aqsha/features/budgets/presentation/cubit/budgets_cubit.dart';
import 'package:aqsha/features/budgets/presentation/cubit/budgets_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late BudgetsRepositoryImpl repo;
  late int food;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = BudgetsRepositoryImpl(db);
    food = (await db.select(db.categories).get())
        .firstWhere((CategoryRow c) => c.nameRu == 'Продукты')
        .id;
  });
  tearDown(() => db.close());

  BudgetsCubit cubit() =>
      BudgetsCubit(repo, clock: () => DateTime(2026, 12, 17, 14));

  Matcher loaded({required int? overallLimit, required int categories}) =>
      isA<BudgetsLoaded>()
          .having(
            (BudgetsLoaded s) => s.overallStatus?.limitMinor,
            'лимит общего бюджета',
            overallLimit,
          )
          .having(
            (BudgetsLoaded s) => s.categoryBudgets.length,
            'бюджетов категорий',
            categories,
          );

  test('общий бюджет — отдельно от бюджетов категорий, со статусом', () async {
    await repo.createBudget(
      categoryId: food,
      period: BudgetPeriod.month,
      limitMinor: 9000000,
    );
    await repo.saveOverallBudget(limitMinor: 30000000);

    final BudgetsCubit c = cubit();
    await expectLater(
      c.stream,
      emitsInOrder(<Matcher>[loaded(overallLimit: 30000000, categories: 1)]),
    );
    final BudgetsLoaded s = c.state as BudgetsLoaded;
    expect(s.overall?.isOverall, isTrue);
    expect(s.overallStatus?.day, 17);
    expect(s.overallStatus?.daysInMonth, 31);
    expect(s.categoryBudgets.map((BudgetProgress b) => b.categoryId), <int?>[
      food,
    ]);
    await c.close();
  });

  test('общий бюджет задали и убрали — список обновляется', () async {
    final BudgetsCubit c = cubit();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<Matcher>[
        loaded(overallLimit: null, categories: 0),
        loaded(overallLimit: 25000000, categories: 0),
        loaded(overallLimit: null, categories: 0),
      ]),
    );
    await c.stream.first;
    await repo.saveOverallBudget(limitMinor: 25000000);
    await c.stream.first;
    await c.delete((c.state as BudgetsLoaded).overall!.id);
    await states;
    await c.close();
  });
}
