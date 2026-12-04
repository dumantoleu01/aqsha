import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart';
import 'package:aqsha/features/budgets/domain/budget_progress.dart';
import 'package:aqsha/features/budgets/presentation/cubit/overall_budget_form_cubit.dart';
import 'package:aqsha/features/budgets/presentation/cubit/overall_budget_form_state.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late BudgetsRepositoryImpl repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = BudgetsRepositoryImpl(db);
  });
  tearDown(() => db.close());

  Future<BudgetProgress?> overall() async => (await repo.watchBudgets().first)
      .where((BudgetProgress b) => b.isOverall)
      .firstOrNull;

  test('открывается с текущим лимитом общего бюджета', () async {
    await repo.saveOverallBudget(limitMinor: 30000000);
    final OverallBudgetFormCubit c = OverallBudgetFormCubit(repo);
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<OverallBudgetFormState>[
        const OverallBudgetFormState(loaded: true, currentLimitMinor: 30000000),
      ]),
    );
    await c.load();
    await states;
    await c.close();
  });

  test('сохраняет лимит из ввода «300 000»', () async {
    final OverallBudgetFormCubit c = OverallBudgetFormCubit(repo);
    await c.load();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<OverallBudgetFormState>[
        const OverallBudgetFormState(loaded: true, saving: true),
        const OverallBudgetFormState(loaded: true, saving: true, saved: true),
      ]),
    );
    await c.save('300 000');
    await states;
    expect((await overall())?.limitMinor, 30000000);
    await c.close();
  });

  test('ноль или не число — ошибка, ничего не сохраняется', () async {
    final OverallBudgetFormCubit c = OverallBudgetFormCubit(repo);
    await c.load();
    final Future<void> states = expectLater(
      c.stream,
      emitsInOrder(<OverallBudgetFormState>[
        const OverallBudgetFormState(loaded: true, invalid: true),
      ]),
    );
    await c.save('0');
    await c.save('абв');
    await states;
    expect(await overall(), isNull);
    await c.close();
  });

  test('«Убрать общий бюджет» удаляет его', () async {
    await repo.saveOverallBudget(limitMinor: 30000000);
    final OverallBudgetFormCubit c = OverallBudgetFormCubit(repo);
    await c.load();
    await c.remove();
    expect(c.state.saved, isTrue);
    expect(await overall(), isNull);
    await c.close();
  });
}
