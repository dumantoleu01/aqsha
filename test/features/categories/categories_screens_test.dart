import 'package:aqsha/core/database/app_database.dart';
import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/categories/domain/categories_repository.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/categories/presentation/categories_screen.dart';
import 'package:aqsha/features/categories/presentation/category_form_screen.dart';
import 'package:aqsha/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:aqsha/features/categories/presentation/cubit/category_form_cubit.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  late AppDatabase db;
  late CategoriesRepository repo;
  late int toi;

  setUp(() async {
    await getIt.reset();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = CategoriesRepositoryImpl(db);
    getIt
      ..registerFactory<CategoriesCubit>(() => CategoriesCubit(repo))
      ..registerFactory<CategoryFormCubit>(() => CategoryFormCubit(repo));
    toi = await repo.createCategory(
      nameKk: 'Той',
      nameRu: 'Той',
      type: EntryType.expense,
    );
    await repo.archiveCategory(toi);
  });

  tearDown(() async {
    await db.close();
    await getIt.reset();
  });

  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester, [String? push]) async {
    tester.view
      ..physicalSize = const Size(390 * 3, 844 * 3)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final GoRouter router = GoRouter(
      initialLocation: '/settings/categories',
      routes: <RouteBase>[
        GoRoute(
          path: '/settings/categories',
          builder: (_, _) => const CategoriesScreen(),
          routes: <RouteBase>[
            GoRoute(
              path: ':id',
              builder: (_, GoRouterState s) => CategoryFormScreen(
                categoryId: int.parse(s.pathParameters['id']!),
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.of(AppSkin.tun, Brightness.light),
        locale: const Locale('ru'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: router,
      ),
    );
    if (push != null) router.push(push);
    await settle(tester);
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('архив — внизу вкладки; «Восстановить» возвращает', (
    WidgetTester tester,
  ) async {
    await open(tester);

    final Finder list = find
        .descendant(
          of: find.byType(ListView),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.byTooltip('Восстановить'),
      200,
      scrollable: list,
    );
    // До конца списка: последняя строка выше кнопки «+».
    await tester.drag(list, const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.text('АРХИВ'), findsOneWidget);
    expect(find.text('Той'), findsOneWidget);
    await tester.tap(find.byTooltip('Восстановить'));
    await settle(tester);

    expect(find.text('АРХИВ'), findsNothing);
    final Category? c = await tester.runAsync<Category?>(
      () => repo.findCategory(toi),
    );
    expect(c!.isArchived, isFalse);
    await unmount(tester);
  });

  testWidgets('тап по категории — правка: имена предзаполнены, сохраняются', (
    WidgetTester tester,
  ) async {
    await open(tester);

    await tester.tap(find.text('Продукты'));
    await settle(tester);
    expect(find.widgetWithText(TextField, 'Азық-түлік'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Продукты'), 'Еда');
    await tester.ensureVisible(find.text('Сохранить'));
    await tester.tap(find.text('Сохранить'));
    await settle(tester);

    expect(find.text('Еда'), findsOneWidget); // снова в списке
    await unmount(tester);
  });

  testWidgets('«В архив» из правки', (WidgetTester tester) async {
    final List<Category> all = (await tester.runAsync<List<Category>>(
      () => repo.watchCategories().first,
    ))!;
    final int food = all.firstWhere((Category c) => c.nameRu == 'Продукты').id;
    await open(tester, '/settings/categories/$food');

    await tester.ensureVisible(find.text('В архив'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('В архив'));
    await settle(tester);

    final Category? c = await tester.runAsync<Category?>(
      () => repo.findCategory(food),
    );
    expect(c!.isArchived, isTrue);
    await unmount(tester);
  });
}
