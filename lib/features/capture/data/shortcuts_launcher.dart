import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:url_launcher/url_launcher.dart';

/// Открывает приложение «Команды» (iOS) для настройки автоматизации.
@lazySingleton
class ShortcutsLauncher {
  ShortcutsLauncher() : _launch = _openExternally;

  @visibleForTesting
  ShortcutsLauncher.withLauncher(this._launch);

  final Future<bool> Function(Uri uri) _launch;

  /// Сразу экран новой автоматизации.
  static final Uri createAutomation = Uri.parse(
    'shortcuts://create-automation',
  );

  /// Запасной путь — просто открыть «Команды».
  static final Uri shortcutsApp = Uri.parse('shortcuts://');

  /// `false` — «Команды» не открылись (нет приложения или схема запрещена).
  Future<bool> openAutomation() async =>
      await _tryLaunch(createAutomation) || await _tryLaunch(shortcutsApp);

  Future<bool> _tryLaunch(Uri uri) async {
    try {
      return await _launch(uri);
    } on PlatformException catch (error) {
      debugPrint('ShortcutsLauncher: $uri: $error');
      return false;
    }
  }

  static Future<bool> _openExternally(Uri uri) =>
      launchUrl(uri, mode: LaunchMode.externalApplication);
}
