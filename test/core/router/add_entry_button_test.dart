import 'package:aqsha/core/router/add_entry_button.dart';
import 'package:aqsha/core/scene/live_effects_cubit.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final Finder ball = find.byKey(const ValueKey<String>('add-entry-ball'));

  Future<void> pumpButton(
    WidgetTester tester,
    AppSkin skin, {
    LiveEffectsCubit? effects,
  }) async {
    int taps = 0;
    final Widget app = MaterialApp(
      theme: AppTheme.of(skin, Brightness.dark),
      locale: const Locale('ru'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Scaffold(
        body: Center(child: AddEntryButton(onPressed: () => taps++)),
      ),
    );
    await tester.pumpWidget(
      effects == null
          ? app
          : BlocProvider<LiveEffectsCubit>.value(value: effects, child: app),
    );
    await tester.pump();
    await tester.tap(find.byType(AddEntryButton));
    expect(taps, 1);
  }

  testWidgets('«Жаңа жыл»: «+» — ёлочный шар и качается', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LiveEffectsCubit effects = LiveEffectsCubit(
      await SharedPreferences.getInstance(),
    );
    addTearDown(effects.close);
    await pumpButton(tester, AppSkin.janaJyl, effects: effects);

    expect(ball, findsOneWidget);
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.binding.hasScheduledFrame, isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('без «Живых эффектов» шар висит неподвижно', (
    WidgetTester tester,
  ) async {
    await pumpButton(tester, AppSkin.janaJyl);
    expect(ball, findsOneWidget);
    // Качайся шар — pumpAndSettle не дождался бы конца.
    await tester.pumpAndSettle();
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('в остальных стилях — обычная «+»', (WidgetTester tester) async {
    for (final AppSkin skin in <AppSkin>[
      AppSkin.tun,
      AppSkin.qara,
      AppSkin.tauelsizdik,
    ]) {
      await pumpButton(tester, skin);
      expect(ball, findsNothing, reason: skin.name);
    }
  });
}
