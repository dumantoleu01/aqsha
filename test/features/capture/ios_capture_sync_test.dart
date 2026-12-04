import 'dart:convert';
import 'dart:io';

import 'package:aqsha/core/enums.dart';
import 'package:aqsha/core/theme/app_skin.dart';
import 'package:aqsha/features/capture/data/capture_directory.dart';
import 'package:aqsha/features/capture/data/capture_inbox_source.dart';
import 'package:aqsha/features/capture/data/capture_settings_repository_impl.dart';
import 'package:aqsha/features/capture/data/capture_snapshot_writer.dart';
import 'package:aqsha/features/capture/data/ios_capture_sync.dart';
import 'package:aqsha/features/capture/domain/build_capture_snapshot.dart';
import 'package:aqsha/features/capture/domain/capture_settings.dart';
import 'package:aqsha/features/categories/data/categories_repository_impl.dart';
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

import 'capture_test_env.dart';

/// На хосте тестов не iOS — включаем синхронизацию принудительно.
class _AlwaysSupportedSync extends IosCaptureSync {
  _AlwaysSupportedSync(
    super.inbox,
    super.save,
    super.build,
    super.writer,
    super.categories,
    super.rules,
    super.settings,
  );

  @override
  bool get isSupported => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late CaptureTestEnv env;
  late Directory root;
  late CaptureSettingsRepositoryImpl settings;
  late IosCaptureSync sync;

  IosCaptureSync create({bool supported = true}) {
    final CaptureDirectory dir = CaptureDirectory.fixed(root);
    final BuildCaptureSnapshot build = BuildCaptureSnapshot(
      CategoriesRepositoryImpl(env.db),
      TransactionsRepositoryImpl(env.db),
      env.rules,
      settings,
    );
    return supported
        ? _AlwaysSupportedSync(
            CaptureInboxSource(dir),
            env.save,
            build,
            CaptureSnapshotWriter(dir),
            CategoriesRepositoryImpl(env.db),
            env.rules,
            settings,
          )
        : IosCaptureSync(
            CaptureInboxSource(dir),
            env.save,
            build,
            CaptureSnapshotWriter(dir),
            CategoriesRepositoryImpl(env.db),
            env.rules,
            settings,
          );
  }

  File snapshotFile() => File(p.join(root.path, 'capture_snapshot.json'));

  Map<String, dynamic> readSnapshot() =>
      jsonDecode(snapshotFile().readAsStringSync()) as Map<String, dynamic>;

  void putInbox(String name, Map<String, Object?> json) {
    final Directory inbox = Directory(p.join(root.path, 'capture_inbox'))
      ..createSync(recursive: true);
    File(p.join(inbox.path, name)).writeAsStringSync(jsonEncode(json));
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    settings = CaptureSettingsRepositoryImpl(
      await SharedPreferences.getInstance(),
    );
    env = CaptureTestEnv();
    await env.account('Kaspi Gold', AccountType.card);
    root = await Directory.systemTemp.createTemp('aqsha_sync_');
  });
  tearDown(() async {
    await sync.dispose();
    await env.dispose();
    await root.delete(recursive: true);
  });

  test('syncNow: забирает входящие через use case и пишет снимок', () async {
    sync = create();
    sync.updateLanguage('kk');
    putInbox('1-a.json', <String, Object?>{
      'id': 'a',
      'kind': 'wallet',
      'createdAt': '2026-12-03T14:32:05+05:00',
      'amount': 3500,
      'merchant': 'MAGNUM',
      'remember': false,
    });

    await sync.syncNow();

    expect(await env.transactions(), hasLength(1));
    expect(Directory(p.join(root.path, 'capture_inbox')).listSync(), isEmpty);
    expect(readSnapshot()['lang'], 'kk');
  });

  test('без известного языка снимок не пишется', () async {
    sync = create();
    await sync.syncNow();
    expect(snapshotFile().existsSync(), isFalse);
  });

  test('смена языка и настроек перезаписывает снимок', () async {
    sync = create();
    sync.start();
    sync.updateLanguage('ru');
    await sync.idle;
    expect(readSnapshot()['lang'], 'ru');

    sync.updateLanguage('kk');
    await sync.idle;
    expect(readSnapshot()['lang'], 'kk');

    await settings.setPopupMode(CapturePopupMode.none);
    await pumpEventQueue();
    await sync.idle;
    expect(readSnapshot()['popupMode'], 'none');
  });

  test('смена темы приложения перезаписывает снимок', () async {
    sync = create();
    sync.start();
    sync.updateLanguage('ru');
    await sync.idle;
    expect(readSnapshot()['theme'], 'system');

    sync.updateTheme('dark');
    await sync.idle;
    expect(readSnapshot()['theme'], 'dark');
  });

  test('смена стиля перезаписывает снимок: имя и палитра стиля', () async {
    sync = create();
    sync.start();
    sync.updateLanguage('ru');
    await sync.idle;
    expect(readSnapshot()['skin'], 'tun');

    sync.updateSkin(AppSkin.pop);
    await sync.idle;
    final Map<String, dynamic> snapshot = readSnapshot();
    expect(snapshot['skin'], 'pop');
    final Map<String, dynamic> palette =
        snapshot['palette'] as Map<String, dynamic>;
    expect((palette['light'] as Map<String, dynamic>)['accent'], 0xFF12A65E);
    expect((palette['dark'] as Map<String, dynamic>)['accent'], 0xFF3DDC84);
  });

  test('новое правило перезаписывает снимок', () async {
    sync = create();
    sync.start();
    sync.updateLanguage('ru');
    await sync.idle;
    await env.rules.remember(
      key: 'magnum',
      categoryId: await env.categoryId('Продукты', EntryType.expense),
    );
    await pumpEventQueue();
    await sync.idle;
    expect(readSnapshot()['rules'], hasLength(1));
  });

  test('возврат в приложение (resumed) снова забирает входящие', () async {
    sync = create();
    sync.start();
    await sync.idle;
    putInbox('2-b.json', <String, Object?>{
      'id': 'b',
      'kind': 'wallet',
      'createdAt': '2026-12-03T15:00:00+05:00',
      'amount': 1000,
      'remember': false,
    });

    final WidgetsBinding binding = WidgetsBinding.instance;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();
    await sync.idle;

    expect(await env.transactions(), hasLength(1));
  });

  test('не iOS: start — no-op, входящие не трогаются', () async {
    sync = create(supported: false);
    putInbox('1-a.json', <String, Object?>{'id': 'a'});
    sync.start();
    sync.updateLanguage('ru');
    await sync.idle;
    expect(
      Directory(p.join(root.path, 'capture_inbox')).listSync(),
      hasLength(1),
    );
    expect(snapshotFile().existsSync(), isFalse);
  });
}
