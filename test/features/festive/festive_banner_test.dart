import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/theme/skin_cubit.dart';
import 'package:aqsha/features/festive/data/festive_memory_prefs.dart';
import 'package:aqsha/features/festive/presentation/cubit/festive_cubit.dart';
import 'package:aqsha/features/festive/presentation/widgets/festive_banner.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SkinCubit skins;
  late FestiveCubit festive;

  Future<void> pumpBanner(WidgetTester tester, DateTime now) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    skins = SkinCubit(prefs);
    festive = FestiveCubit(skins, FestiveMemoryPrefs(prefs), clock: () => now);
    await festive.check();
    addTearDown(() async {
      await festive.close();
      await skins.close();
    });
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: <BlocProvider<dynamic>>[
          BlocProvider<SkinCubit>.value(value: skins),
          BlocProvider<FestiveCubit>.value(value: festive),
        ],
        child: MaterialApp(
          theme: AppTheme.of(AppSkin.tun, Brightness.light),
          locale: const Locale('ru'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const Scaffold(body: FestiveBanner()),
        ),
      ),
    );
  }

  testWidgets('15 декабря: «35 лет Независимости», «Включить» ставит стиль', (
    WidgetTester tester,
  ) async {
    await pumpBanner(tester, DateTime(2026, 12, 15));
    expect(find.text('35 лет Независимости'), findsOneWidget);

    await tester.tap(find.text('Включить'));
    await tester.pumpAndSettle();

    expect(skins.state, AppSkin.tauelsizdik);
    expect(find.text('35 лет Независимости'), findsNothing);
  });

  testWidgets('Новый год: ёлка в баннере, «Не сейчас» прячет его', (
    WidgetTester tester,
  ) async {
    await pumpBanner(tester, DateTime(2026, 12, 28));
    expect(find.text('Скоро Новый год'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);

    await tester.tap(find.text('Не сейчас'));
    await tester.pumpAndSettle();

    expect(find.text('Скоро Новый год'), findsNothing);
    expect(skins.state, AppSkin.tun);
  });

  testWidgets('вне праздников и без кубита — пусто', (
    WidgetTester tester,
  ) async {
    await pumpBanner(tester, DateTime(2026, 12, 6));
    expect(find.byType(Card), findsNothing);

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: FestiveBanner())),
    );
    expect(find.byType(Card), findsNothing);
  });
}
