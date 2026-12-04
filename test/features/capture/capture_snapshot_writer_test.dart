import 'dart:convert';
import 'dart:io';

import 'package:aqsha/features/capture/data/capture_directory.dart';
import 'package:aqsha/features/capture/data/capture_snapshot_writer.dart';
import 'package:aqsha/features/capture/domain/capture_settings.dart';
import 'package:aqsha/features/capture/domain/capture_snapshot.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;

  setUp(
    () async => root = await Directory.systemTemp.createTemp('aqsha_snap_'),
  );
  tearDown(() => root.delete(recursive: true));

  const CaptureSnapshot snapshot = CaptureSnapshot(
    lang: 'ru',
    popupMode: CapturePopupMode.snippet,
    showRecordedToast: true,
    skin: 'tun',
    palette: SnapshotPalette(
      light: SnapshotColors(
        surface: 0xFFFFFFFF,
        ink: 0xFF0B1324,
        muted: 0xFF5B6880,
        accent: 0xFF0A84D6,
        accentContainer: 0xFFDDEEF9,
        onAccentContainer: 0xFF0B4674,
      ),
      dark: SnapshotColors(
        surface: 0xFF121A2A,
        ink: 0xFFEEF3FF,
        muted: 0xFF8A97B3,
        accent: 0xFF4CC3FF,
        accentContainer: 0xFF1F3F59,
        onAccentContainer: 0xFF95D9FF,
      ),
    ),
    categories: <SnapshotCategory>[
      SnapshotCategory(
        id: 1,
        name: 'Продукты',
        symbol: 'cart.fill',
        color: 4283215696,
        colorDark: 4281915786,
        usage: 12,
      ),
    ],
    rules: <SnapshotKey>[SnapshotKey(key: 'magnum', categoryId: 1)],
    keywords: <SnapshotKey>[SnapshotKey(key: 'magnum', categoryId: 1)],
  );

  test(
    'пишет capture_snapshot.json по контракту и не оставляет temp-файл',
    () async {
      final Directory nested = Directory(p.join(root.path, 'not-yet-created'));
      await CaptureSnapshotWriter(
        CaptureDirectory.fixed(nested),
      ).write(snapshot);

      final File file = File(p.join(nested.path, 'capture_snapshot.json'));
      final Map<String, dynamic> json =
          jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      expect(json, <String, dynamic>{
        'version': 1,
        'lang': 'ru',
        'popupMode': 'snippet',
        'showRecordedToast': true,
        'theme': 'system',
        'skin': 'tun',
        'palette': <String, dynamic>{
          'light': <String, dynamic>{
            'surface': 0xFFFFFFFF,
            'ink': 0xFF0B1324,
            'muted': 0xFF5B6880,
            'accent': 0xFF0A84D6,
            'accentContainer': 0xFFDDEEF9,
            'onAccentContainer': 0xFF0B4674,
          },
          'dark': <String, dynamic>{
            'surface': 0xFF121A2A,
            'ink': 0xFFEEF3FF,
            'muted': 0xFF8A97B3,
            'accent': 0xFF4CC3FF,
            'accentContainer': 0xFF1F3F59,
            'onAccentContainer': 0xFF95D9FF,
          },
        },
        'categories': <dynamic>[
          <String, dynamic>{
            'id': 1,
            'name': 'Продукты',
            'symbol': 'cart.fill',
            'color': 4283215696,
            'colorDark': 4281915786,
            'usage': 12,
          },
        ],
        'rules': <dynamic>[
          <String, dynamic>{'key': 'magnum', 'categoryId': 1},
        ],
        'keywords': <dynamic>[
          <String, dynamic>{'key': 'magnum', 'categoryId': 1},
        ],
      });
      expect(
        nested.listSync().map((FileSystemEntity e) => p.basename(e.path)),
        <String>['capture_snapshot.json'],
      );
    },
  );

  test('перезапись заменяет файл целиком', () async {
    final CaptureSnapshotWriter writer = CaptureSnapshotWriter(
      CaptureDirectory.fixed(root),
    );
    await writer.write(snapshot);
    await writer.write(snapshot.copyWith(lang: 'kk'));
    final String text = await File(
      p.join(root.path, 'capture_snapshot.json'),
    ).readAsString();
    expect((jsonDecode(text) as Map<String, dynamic>)['lang'], 'kk');
  });
}
