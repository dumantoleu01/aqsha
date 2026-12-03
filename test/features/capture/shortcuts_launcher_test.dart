import 'package:aqsha/features/capture/data/shortcuts_launcher.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('открывает создание автоматизации', () async {
    final List<Uri> opened = <Uri>[];
    final ShortcutsLauncher launcher = ShortcutsLauncher.withLauncher((
      Uri u,
    ) async {
      opened.add(u);
      return true;
    });

    expect(await launcher.openAutomation(), isTrue);
    expect(opened, <Uri>[ShortcutsLauncher.createAutomation]);
  });

  test('не открылось → запасной shortcuts://', () async {
    final List<Uri> opened = <Uri>[];
    final ShortcutsLauncher launcher = ShortcutsLauncher.withLauncher((
      Uri u,
    ) async {
      opened.add(u);
      return u == ShortcutsLauncher.shortcutsApp;
    });

    expect(await launcher.openAutomation(), isTrue);
    expect(opened, <Uri>[
      ShortcutsLauncher.createAutomation,
      ShortcutsLauncher.shortcutsApp,
    ]);
  });

  test('ошибка платформы → запасной, ничего не открылось → false', () async {
    final ShortcutsLauncher launcher = ShortcutsLauncher.withLauncher((
      Uri u,
    ) async {
      if (u == ShortcutsLauncher.createAutomation) {
        throw PlatformException(code: 'ACTIVITY_NOT_FOUND');
      }
      return false;
    });

    expect(await launcher.openAutomation(), isFalse);
  });
}
