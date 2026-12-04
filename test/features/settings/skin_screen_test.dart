import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/theme/skin_cubit.dart';
import 'package:aqsha/core/theme/skin_tokens.dart';
import 'package:aqsha/features/settings/presentation/skin_screen.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SkinCubit cubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    cubit = SkinCubit(await SharedPreferences.getInstance());
  });
  tearDown(() => cubit.close());

  /// Экран «Стиль» в приложении, тема которого — от выбранного стиля.
  Widget app({Brightness brightness = Brightness.light}) =>
      BlocProvider<SkinCubit>.value(
        value: cubit,
        child: BlocBuilder<SkinCubit, AppSkin>(
          builder: (BuildContext context, AppSkin skin) => MaterialApp(
            theme: AppTheme.of(skin, brightness),
            locale: const Locale('ru'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const SkinScreen(),
          ),
        ),
      );

  /// Высокий экран: все четыре карточки стилей видны без прокрутки.
  Future<void> pumpScreen(
    WidgetTester tester, {
    Brightness brightness = Brightness.light,
  }) async {
    await tester.binding.setSurfaceSize(const Size(420, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(app(brightness: brightness));
    await tester.pumpAndSettle();
  }

  SkinTokens tokensOf(WidgetTester tester) => Theme.of(
    tester.element(find.byType(SkinScreen)),
  ).extension<SkinTokens>()!;

  testWidgets('четыре стиля с превью: сумма и четыре категории', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester);

    for (final String name in <String>['Түн', 'Дала', 'Pop', 'Классика']) {
      expect(find.text(name), findsOneWidget);
    }
    // Money.format ставит неразрывные пробелы.
    expect(find.textContaining(RegExp(r'^186\s400\s₸$')), findsNWidgets(4));
    expect(find.byKey(const ValueKey<String>('skin-dot')), findsNWidgets(16));
  });

  testWidgets('выбранный стиль отмечен, остальные — нет', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester);

    expect(
      tester.getSemantics(find.bySemanticsLabel(RegExp('^Түн'))),
      containsSemantics(isSelected: true, isInMutuallyExclusiveGroup: true),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel(RegExp('^Дала'))),
      containsSemantics(isSelected: false),
    );
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });

  testWidgets('нажатие меняет стиль сразу — и тему приложения', (
    WidgetTester tester,
  ) async {
    await pumpScreen(tester);
    expect(tokensOf(tester).skin, AppSkin.tun);

    await tester.tap(find.text('Дала'));
    await tester.pumpAndSettle();

    expect(cubit.state, AppSkin.dala);
    expect(tokensOf(tester).skin, AppSkin.dala);
    expect(
      tester.getSemantics(find.bySemanticsLabel(RegExp('^Дала'))),
      containsSemantics(isSelected: true),
    );
  });

  testWidgets('превью — в яркости текущей темы', (WidgetTester tester) async {
    await pumpScreen(tester, brightness: Brightness.dark);

    final Iterable<SkinTokens> previews = tester
        .widgetList<Theme>(
          find.descendant(
            of: find.byType(SkinScreen),
            matching: find.byType(Theme),
          ),
        )
        .map((Theme t) => t.data.extension<SkinTokens>()!);
    expect(
      previews.map((SkinTokens t) => t.skin).toSet(),
      AppSkin.values.toSet(),
    );
    expect(
      previews.every((SkinTokens t) => t.brightness == Brightness.dark),
      isTrue,
    );
  });
}
