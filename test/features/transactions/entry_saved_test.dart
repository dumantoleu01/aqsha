import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/core/theme/app_theme.dart';
import 'package:aqsha/core/ui/celebration_image.dart';
import 'package:aqsha/core/ui/pop_object.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/transactions/domain/saved_entry.dart';
import 'package:aqsha/features/transactions/presentation/widgets/entry_saved/entry_saved_view.dart';
import 'package:aqsha/features/transactions/presentation/widgets/entry_saved/saved_celebration.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('что показывает «Записано»', () {
    test('расход: улыбка → глаза-сердечки, доход: мешок → звёзды', () {
      for (final AppSkin skin in <AppSkin>[AppSkin.qara, AppSkin.tauelsizdik]) {
        expect(savedCelebrationOf(skin, EntryType.expense), (
          from: CelebrationImage.smile,
          to: CelebrationImage.heartEyes,
        ));
        expect(savedCelebrationOf(skin, EntryType.income), (
          from: CelebrationImage.moneyBag,
          to: CelebrationImage.starStruck,
        ));
      }
    });

    test('«Жаңа жыл»: подарок → хлопушка, перевод — ёлка', () {
      expect(savedCelebrationOf(AppSkin.janaJyl, EntryType.expense), (
        from: CelebrationImage.gift,
        to: CelebrationImage.partyPopper,
      ));
      expect(
        savedCelebrationOf(AppSkin.janaJyl, EntryType.transfer).from,
        CelebrationImage.christmasTree,
      );
    });
  });

  const Category coffee = Category(
    id: 3,
    nameKk: 'Кафе',
    nameRu: 'Кафе и рестораны',
    type: EntryType.expense,
  );

  Future<bool?> pumpSaved(
    WidgetTester tester,
    SavedEntry entry, {
    bool reduceMotion = false,
    String locale = 'ru',
  }) async {
    bool? closed;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.of(AppSkin.qara, Brightness.dark),
        locale: Locale(locale),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (BuildContext context, Widget? a) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            disableAnimations: reduceMotion,
          ),
          child: a!,
        ),
        home: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () async {
              await showEntrySaved(context, entry);
              closed = true;
            },
            child: const Text('сохранить'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('сохранить'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    return closed;
  }

  testWidgets('«Записано», сумма со знаком и категория; тап закрывает', (
    WidgetTester tester,
  ) async {
    await pumpSaved(
      tester,
      const SavedEntry(
        type: EntryType.expense,
        amountMinor: 250000,
        category: coffee,
      ),
    );

    expect(find.text('Записано'), findsOneWidget);
    expect(
      find.textContaining(RegExp(r'^−\s2\s500\s₸ · Кафе и рестораны$')),
      findsOneWidget,
    );
    expect(find.byType(PopObject), findsOneWidget);

    await tester.tap(find.text('Записано'));
    await tester.pumpAndSettle();
    expect(find.text('Записано'), findsNothing);
  });

  testWidgets('заметка важнее категории; закрывается сам через 1,8 с', (
    WidgetTester tester,
  ) async {
    await pumpSaved(
      tester,
      const SavedEntry(
        type: EntryType.income,
        amountMinor: 4500000,
        note: 'аванс',
      ),
      locale: 'kk',
    );
    expect(find.text('Жазылды'), findsOneWidget);
    expect(find.textContaining('аванс'), findsOneWidget);
    expect(find.textContaining('+'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();
    expect(find.text('Жазылды'), findsNothing);
  });

  testWidgets('предмет меняет состояние: сначала спокойный, потом радостный', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PopObject(
          from: CelebrationImage.smile,
          to: CelebrationImage.heartEyes,
        ),
      ),
    );
    Image image() => tester.widget<Image>(find.byType(Image));
    String asset() => (image().image as AssetImage).assetName;

    expect(asset(), CelebrationImage.smile.asset);
    await tester.pump(const Duration(milliseconds: 500));
    expect(asset(), CelebrationImage.heartEyes.asset);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('«Уменьшить движение»: сразу радостный и неподвижный', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: (BuildContext context, Widget? a) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: a!,
        ),
        home: const PopObject(
          from: CelebrationImage.smile,
          to: CelebrationImage.heartEyes,
        ),
      ),
    );
    await tester.pump();
    final Image image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, CelebrationImage.heartEyes.asset);
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
