import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/core/router/app_router.dart';
import 'package:aqsha/features/data_reset/domain/data_reset.dart';
import 'package:aqsha/features/data_reset/presentation/cubit/data_reset_cubit.dart';
import 'package:aqsha/features/data_reset/presentation/widgets/reset_data_tile.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

class _FakeReset implements DataReset {
  int calls = 0;

  @override
  Future<void> resetAll() async => calls++;
}

Widget _app() => MaterialApp.router(
  locale: const Locale('ru'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  routerConfig: GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (_, _) =>
            Scaffold(body: ListView(children: const <Widget>[ResetDataTile()])),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, _) => const Scaffold(body: Text('приветствие')),
      ),
    ],
  ),
);

void main() {
  late _FakeReset reset;

  setUp(() {
    reset = _FakeReset();
    getIt.registerFactory<DataResetCubit>(() => DataResetCubit(reset));
    onboardingCompleted = true;
  });

  tearDown(() async {
    await getIt.reset();
    onboardingCompleted = true;
  });

  testWidgets('«Отмена» ничего не удаляет', (WidgetTester tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Сбросить все данные'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();

    expect(reset.calls, 0);
    expect(find.text('Сбросить все данные'), findsOneWidget);
  });

  testWidgets('«Удалить всё» сбрасывает и открывает приветствие', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Сбросить все данные'));
    await tester.pumpAndSettle();
    expect(find.text('Удалить все данные?'), findsOneWidget);
    await tester.tap(find.text('Удалить всё'));
    await tester.pumpAndSettle();

    expect(reset.calls, 1);
    expect(onboardingCompleted, isFalse);
    expect(find.text('приветствие'), findsOneWidget);
  });
}
