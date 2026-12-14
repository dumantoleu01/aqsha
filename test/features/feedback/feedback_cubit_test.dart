import 'package:aqsha/features/feedback/domain/feedback_kind.dart';
import 'package:aqsha/features/feedback/domain/feedback_message.dart';
import 'package:aqsha/features/feedback/domain/feedback_repository.dart';
import 'package:aqsha/features/feedback/presentation/cubit/feedback_cubit.dart';
import 'package:aqsha/features/feedback/presentation/cubit/feedback_state.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRepository implements FeedbackRepository {
  _FakeRepository({this.failures = 0});

  /// Сколько первых отправок падает.
  int failures;
  final List<FeedbackMessage> sent = <FeedbackMessage>[];

  @override
  Future<void> send(FeedbackMessage message) async {
    if (failures > 0) {
      failures--;
      throw const FeedbackNotSent();
    }
    sent.add(message);
  }
}

void main() {
  test('отправка: идёт → отправлено, текст и контакт без пробелов по краям',
      () async {
    final _FakeRepository repo = _FakeRepository();
    final FeedbackCubit cubit = FeedbackCubit(repo);
    cubit.pickKind(FeedbackKind.bug);

    final Future<void> states = expectLater(
      cubit.stream,
      emitsInOrder(<FeedbackState>[
        const FeedbackState(
          kind: FeedbackKind.bug,
          status: FeedbackStatus.sending,
        ),
        const FeedbackState(kind: FeedbackKind.bug, status: FeedbackStatus.sent),
      ]),
    );
    await cubit.send(
      text: '  Не грузится выписка Kaspi \n',
      contact: ' @aidos ',
      language: 'kk',
    );

    await states;
    expect(repo.sent, <FeedbackMessage>[
      const FeedbackMessage(
        kind: FeedbackKind.bug,
        text: 'Не грузится выписка Kaspi',
        contact: '@aidos',
        language: 'kk',
      ),
    ]);
    await cubit.close();
  });

  test('пустой контакт уходит как null', () async {
    final _FakeRepository repo = _FakeRepository();
    final FeedbackCubit cubit = FeedbackCubit(repo);

    await cubit.send(text: 'Добавьте тёмную иконку', contact: '   ', language: 'ru');

    expect(repo.sent.single.contact, isNull);
    expect(repo.sent.single.kind, FeedbackKind.idea);
    await cubit.close();
  });

  test('пустой текст не отправляется', () async {
    final _FakeRepository repo = _FakeRepository();
    final FeedbackCubit cubit = FeedbackCubit(repo);

    await cubit.send(text: ' \n ', contact: '@aidos', language: 'ru');

    expect(repo.sent, isEmpty);
    expect(cubit.state.status, FeedbackStatus.editing);
    await cubit.close();
  });

  test('ошибка → failed, повторная отправка доходит', () async {
    final _FakeRepository repo = _FakeRepository(failures: 1);
    final FeedbackCubit cubit = FeedbackCubit(repo);

    final Future<void> states = expectLater(
      cubit.stream.map((FeedbackState s) => s.status),
      emitsInOrder(<FeedbackStatus>[
        FeedbackStatus.sending,
        FeedbackStatus.failed,
        FeedbackStatus.sending,
        FeedbackStatus.sent,
      ]),
    );
    await cubit.send(text: 'Медленно открывается', language: 'ru');
    await cubit.send(text: 'Медленно открывается', language: 'ru');

    await states;
    expect(repo.sent, hasLength(1));
    await cubit.close();
  });

  test('повторное нажатие во время отправки игнорируется', () async {
    final _FakeRepository repo = _FakeRepository();
    final FeedbackCubit cubit = FeedbackCubit(repo);

    await Future.wait(<Future<void>>[
      cubit.send(text: 'Спасибо!', language: 'ru'),
      cubit.send(text: 'Спасибо!', language: 'ru'),
    ]);

    expect(repo.sent, hasLength(1));
    await cubit.close();
  });

  test('после отправки тип не меняется и повтор не уходит', () async {
    final _FakeRepository repo = _FakeRepository();
    final FeedbackCubit cubit = FeedbackCubit(repo);
    await cubit.send(text: 'Спасибо!', language: 'ru');

    cubit.pickKind(FeedbackKind.other);
    await cubit.send(text: 'Спасибо!', language: 'ru');

    expect(cubit.state.kind, FeedbackKind.idea);
    expect(repo.sent, hasLength(1));
    await cubit.close();
  });
}
