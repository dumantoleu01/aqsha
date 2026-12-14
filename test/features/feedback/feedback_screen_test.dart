import 'package:aqsha/core/di/injection.dart';
import 'package:aqsha/features/feedback/domain/feedback_kind.dart';
import 'package:aqsha/features/feedback/domain/feedback_message.dart';
import 'package:aqsha/features/feedback/domain/feedback_repository.dart';
import 'package:aqsha/features/feedback/presentation/cubit/feedback_cubit.dart';
import 'package:aqsha/features/feedback/presentation/feedback_screen.dart';
import 'package:aqsha/features/feedback/presentation/widgets/feedback_tile.dart';
import 'package:aqsha/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

class _FakeRepository implements FeedbackRepository {
  bool offline = false;
  final List<FeedbackMessage> sent = <FeedbackMessage>[];

  @override
  Future<void> send(FeedbackMessage message) async {
    if (offline) throw const FeedbackNotSent();
    sent.add(message);
  }
}

/// Настройки с одной плиткой «Обратная связь» и сам экран поверх.
Widget _app() => MaterialApp.router(
  locale: const Locale('ru'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  routerConfig: GoRouter(
    initialLocation: '/settings',
    routes: <RouteBase>[
      GoRoute(
        path: '/settings',
        builder: (_, _) =>
            Scaffold(body: ListView(children: const <Widget>[FeedbackTile()])),
      ),
      GoRoute(
        path: '/settings/feedback',
        builder: (_, _) => const FeedbackScreen(),
      ),
    ],
  ),
);

Future<void> _openScreen(WidgetTester tester) async {
  await tester.pumpWidget(_app());
  await tester.pumpAndSettle();
  await tester.tap(find.text('Обратная связь'));
  await tester.pumpAndSettle();
}

Finder get _sendButton => find.widgetWithText(FilledButton, 'Отправить');

/// Кнопка внизу формы — в тестовом окне 800×600 её надо докрутить.
/// `enterText` не перерисовывает кадр: без `pump` кнопка ещё неактивна.
Future<void> _tapSend(WidgetTester tester) async {
  await tester.pump();
  await tester.ensureVisible(_sendButton);
  await tester.tap(_sendButton);
  await tester.pumpAndSettle();
}

void main() {
  late _FakeRepository repo;

  setUp(() {
    repo = _FakeRepository();
    getIt.registerFactory<FeedbackCubit>(() => FeedbackCubit(repo));
  });

  tearDown(() => getIt.reset());

  testWidgets('без текста «Отправить» не нажимается', (
    WidgetTester tester,
  ) async {
    await _openScreen(tester);

    expect(tester.widget<FilledButton>(_sendButton).onPressed, isNull);

    await tester.enterText(find.byType(TextField).first, 'Добавьте виджет');
    await tester.pump();

    expect(tester.widget<FilledButton>(_sendButton).onPressed, isNotNull);
  });

  testWidgets('ошибка с выбранным типом и контактом уходит и благодарит', (
    WidgetTester tester,
  ) async {
    await _openScreen(tester);

    await tester.tap(find.text('Ошибка'));
    await tester.enterText(find.byType(TextField).at(0), 'Вылетает импорт');
    await tester.enterText(find.byType(TextField).at(1), '@aidos');
    await _tapSend(tester);

    expect(repo.sent, <FeedbackMessage>[
      const FeedbackMessage(
        kind: FeedbackKind.bug,
        text: 'Вылетает импорт',
        contact: '@aidos',
        language: 'ru',
      ),
    ]);
    expect(find.text('Спасибо!'), findsOneWidget);
    expect(_sendButton, findsNothing);
  });

  testWidgets('без интернета — подсказка, текст остаётся', (
    WidgetTester tester,
  ) async {
    repo.offline = true;
    await _openScreen(tester);

    await tester.enterText(find.byType(TextField).first, 'Медленно');
    await _tapSend(tester);

    expect(find.textContaining('Не отправилось'), findsOneWidget);
    expect(find.text('Медленно'), findsOneWidget);
    expect(tester.widget<FilledButton>(_sendButton).onPressed, isNotNull);
  });

  testWidgets('«Готово» после отправки возвращает в настройки', (
    WidgetTester tester,
  ) async {
    await _openScreen(tester);
    await tester.enterText(find.byType(TextField).first, 'Спасибо за Aqsha');
    await _tapSend(tester);

    await tester.tap(find.text('Готово'));
    await tester.pumpAndSettle();

    expect(find.byType(FeedbackScreen), findsNothing);
    expect(find.text('Обратная связь'), findsOneWidget);
  });
}
