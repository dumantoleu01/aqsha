import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/categories/domain/category.dart';
import 'package:aqsha/features/dashboard/presentation/dashboard_screen.dart';
import 'package:aqsha/features/transactions/domain/saved_entry.dart';
import 'package:aqsha/features/transactions/presentation/widgets/entry_saved/entry_saved_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Этап 9: «Записано» поверх главной — кадр, когда предмет уже сменил
/// состояние и лучи раскрылись; потом экран закрывается сам.
Future<void> captureSaved(
  WidgetTester tester, {
  required Future<void> Function(String name) capture,
}) async {
  final BuildContext context = tester.element(find.byType(DashboardScreen));
  showEntrySaved(
    context,
    const SavedEntry(
      type: EntryType.expense,
      amountMinor: 250000,
      category: Category(
        id: 0,
        nameKk: 'Кафе',
        nameRu: 'Кафе и рестораны',
        type: EntryType.expense,
      ),
    ),
  );
  for (int i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 200)),
  );
  await tester.pump();
  await capture('01b-saved');
  await tester.pump(EntrySavedView.stay);
  await tester.pumpAndSettle();
}
