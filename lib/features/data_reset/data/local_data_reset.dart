import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/database/app_database.dart';
import '../../capture/data/capture_directory.dart';
import '../../capture/data/capture_inbox_source.dart';
import '../../onboarding/domain/onboarding_flag.dart';
import '../../payments/domain/payday_settings_repository.dart';
import '../domain/data_reset.dart';

/// Сброс на телефоне: база, «входящие» автозаписи iOS, день зарплаты и
/// отметка о пройденном приветствии (первый счёт заводится там).
/// Экраны, виджеты и напоминания обновятся сами — они следят за базой.
@LazySingleton(as: DataReset)
class LocalDataReset implements DataReset {
  LocalDataReset(this._db, this._captureDir, this._payday, this._prefs);

  final AppDatabase _db;
  final CaptureDirectory _captureDir;
  final PaydaySettingsRepository _payday;
  final SharedPreferences _prefs;

  @override
  Future<void> resetAll() async {
    await _db.wipeAll();
    await _payday.setManualDay(null);
    await _clearCaptureInbox();
    await _prefs.remove(onboardedPrefKey);
  }

  Future<void> _clearCaptureInbox() async {
    final Directory inbox = Directory(
      p.join((await _captureDir.root()).path, CaptureInboxSource.folderName),
    );
    if (!await inbox.exists()) return;
    await inbox.delete(recursive: true);
  }
}
