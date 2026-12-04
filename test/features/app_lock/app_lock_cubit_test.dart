import 'dart:async';

import 'package:aqsha/features/app_lock/data/app_lock_settings_repository_impl.dart';
import 'package:aqsha/features/app_lock/domain/device_authenticator.dart';
import 'package:aqsha/features/app_lock/presentation/cubit/app_lock_cubit.dart';
import 'package:aqsha/features/app_lock/presentation/cubit/app_lock_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_device_authenticator.dart';

void main() {
  late FakeDeviceAuthenticator auth;
  late AppLockSettingsRepositoryImpl settings;
  late DateTime now;

  Future<void> prefs({bool enabled = false}) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      if (enabled) AppLockSettingsRepositoryImpl.key: true,
    });
    settings = AppLockSettingsRepositoryImpl(
      await SharedPreferences.getInstance(),
    );
  }

  setUp(() async {
    auth = FakeDeviceAuthenticator();
    now = DateTime(2026, 12, 4, 10);
    await prefs();
  });

  AppLockCubit cubit() => AppLockCubit(auth, settings, clock: () => now);

  /// Уход в фон на [away] и возврат.
  void background(AppLockCubit c, Duration away) {
    c
      ..lifecycleChanged(AppLifecycleState.inactive)
      ..lifecycleChanged(AppLifecycleState.hidden)
      ..lifecycleChanged(AppLifecycleState.paused);
    now = now.add(away);
    c
      ..lifecycleChanged(AppLifecycleState.hidden)
      ..lifecycleChanged(AppLifecycleState.inactive)
      ..lifecycleChanged(AppLifecycleState.resumed);
  }

  test(
    'по умолчанию выключена: не блокирует ни при запуске, ни после фона',
    () async {
      final AppLockCubit c = cubit();
      expect(c.state.enabled, isFalse);
      expect(c.state.locked, isFalse);
      background(c, const Duration(minutes: 5));
      expect(c.state.locked, isFalse);
      expect(c.state.obscured, isFalse);
      await c.close();
    },
  );

  test(
    'включена: блокирует при холодном запуске, проверка открывает',
    () async {
      await prefs(enabled: true);
      final AppLockCubit c = cubit();
      expect(c.state.locked, isTrue);
      await Future<void>.delayed(Duration.zero); // вид разблокировки загружен

      final Future<void> states = expectLater(
        c.stream,
        emitsInOrder(<Matcher>[
          isA<AppLockState>()
              .having((AppLockState s) => s.authenticating, 'проверка', isTrue)
              .having((AppLockState s) => s.locked, 'закрыто', isTrue),
          isA<AppLockState>()
              .having((AppLockState s) => s.authenticating, 'проверка', isFalse)
              .having((AppLockState s) => s.locked, 'закрыто', isFalse),
        ]),
      );
      await c.unlock('Откройте Aqsha');
      await states;
      expect(auth.reasons, <String>['Откройте Aqsha']);
      await c.close();
    },
  );

  test('отмена проверки — остаётся экран блокировки', () async {
    await prefs(enabled: true);
    auth.result = DeviceAuthResult.cancelled;
    final AppLockCubit c = cubit();
    await c.unlock('r');
    expect(c.state.locked, isTrue);
    expect(c.state.authenticating, isFalse);
    await c.close();
  });

  test(
    'в фоне меньше минуты — не блокирует, минута и больше — блокирует',
    () async {
      await prefs(enabled: true);
      final AppLockCubit c = cubit();
      await c.unlock('r');

      background(c, const Duration(seconds: 59));
      expect(c.state.locked, isFalse);

      final int prompts = c.state.prompt;
      background(c, const Duration(seconds: 60));
      expect(c.state.locked, isTrue);
      // После возврата экран блокировки сам просит проверку.
      expect(c.state.prompt, prompts + 1);
      await c.close();
    },
  );

  test('пока в фоне или неактивно — содержимое закрыто заглушкой', () async {
    await prefs(enabled: true);
    final AppLockCubit c = cubit();
    await c.unlock('r');

    c.lifecycleChanged(AppLifecycleState.inactive);
    expect(c.state.obscured, isTrue);
    c.lifecycleChanged(AppLifecycleState.paused);
    expect(c.state.obscured, isTrue);
    c.lifecycleChanged(AppLifecycleState.resumed);
    expect(c.state.obscured, isFalse);
    await c.close();
  });

  test(
    'системное окно проверки (inactive → resumed) не просит её снова',
    () async {
      await prefs(enabled: true);
      auth.result = DeviceAuthResult.cancelled;
      final AppLockCubit c = cubit();
      final int prompts = c.state.prompt;
      await c.unlock('r');
      c
        ..lifecycleChanged(AppLifecycleState.inactive)
        ..lifecycleChanged(AppLifecycleState.resumed);
      expect(c.state.prompt, prompts);
      expect(c.state.locked, isTrue);
      await c.close();
    },
  );

  test(
    'код телефона в отдельном окне дольше минуты — не блокирует заново',
    () async {
      await prefs(enabled: true);
      final AppLockCubit c = cubit();
      final Completer<DeviceAuthResult> pin = Completer<DeviceAuthResult>();
      auth.pending = pin;
      final Future<void> unlocking = c.unlock('r');
      c.lifecycleChanged(AppLifecycleState.paused);
      now = now.add(const Duration(minutes: 2));
      pin.complete(DeviceAuthResult.success);
      await unlocking;
      c.lifecycleChanged(AppLifecycleState.resumed);
      expect(c.state.locked, isFalse);
      await c.close();
    },
  );

  group('настройка', () {
    test('включается только после успешной проверки и сохраняется', () async {
      final AppLockCubit c = cubit();
      await c.setEnabled(true, reason: 'Включить блокировку');
      expect(c.state.enabled, isTrue);
      expect(c.state.locked, isFalse);
      expect(settings.enabled, isTrue);

      await c.setEnabled(false, reason: 'r');
      expect(c.state.enabled, isFalse);
      expect(settings.enabled, isFalse);
      await c.close();
    });

    test('нет ни биометрии, ни кода — сообщение, не включается', () async {
      auth.available = false;
      final AppLockCubit c = cubit();
      await c.setEnabled(true, reason: 'r');
      expect(c.state.enabled, isFalse);
      expect(c.state.notice, AppLockNotice.unavailable);
      expect(auth.reasons, isEmpty);
      expect(settings.enabled, isFalse);

      c.noticeShown();
      expect(c.state.notice, isNull);
      await c.close();
    });

    test('отменили проверку — не включается и без сообщения', () async {
      auth.result = DeviceAuthResult.cancelled;
      final AppLockCubit c = cubit();
      await c.setEnabled(true, reason: 'r');
      expect(c.state.enabled, isFalse);
      expect(c.state.notice, isNull);
      await c.close();
    });

    test('вид разблокировки — для подписи кнопки', () async {
      auth.kind = DeviceUnlockKind.touchId;
      final AppLockCubit c = cubit();
      await c.stream.firstWhere(
        (AppLockState s) => s.kind == DeviceUnlockKind.touchId,
      );
      await c.close();
    });
  });
}
