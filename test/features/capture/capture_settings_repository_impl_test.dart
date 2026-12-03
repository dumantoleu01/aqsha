import 'package:aqsha/features/capture/data/capture_settings_repository_impl.dart';
import 'package:aqsha/features/capture/domain/capture_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<CaptureSettingsRepositoryImpl> repoWith(
    Map<String, Object> values,
  ) async {
    SharedPreferences.setMockInitialValues(values);
    return CaptureSettingsRepositoryImpl(await SharedPreferences.getInstance());
  }

  test('по умолчанию: snippet и показывать «Записано»', () async {
    final CaptureSettingsRepositoryImpl repo = await repoWith(
      <String, Object>{},
    );
    expect(
      repo.current,
      const CaptureSettings(
        popupMode: CapturePopupMode.snippet,
        showRecordedToast: true,
      ),
    );
  });

  test('читает сохранённое; мусорное значение → snippet', () async {
    expect(
      (await repoWith(<String, Object>{
        'capture.popupMode': 'none',
        'capture.showRecordedToast': false,
      })).current,
      const CaptureSettings(
        popupMode: CapturePopupMode.none,
        showRecordedToast: false,
      ),
    );
    expect(
      (await repoWith(<String, Object>{
        'capture.popupMode': '???',
      })).current.popupMode,
      CapturePopupMode.snippet,
    );
  });

  test('сохранение пишет в prefs и оповещает подписчиков', () async {
    final CaptureSettingsRepositoryImpl repo = await repoWith(
      <String, Object>{},
    );
    final Future<List<CaptureSettings>> emitted = repo.watch().take(2).toList();

    await repo.setPopupMode(CapturePopupMode.choice);
    await repo.setShowRecordedToast(false);

    expect(await emitted, <CaptureSettings>[
      const CaptureSettings(
        popupMode: CapturePopupMode.choice,
        showRecordedToast: true,
      ),
      const CaptureSettings(
        popupMode: CapturePopupMode.choice,
        showRecordedToast: false,
      ),
    ]);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('capture.popupMode'), 'choice');
    expect(prefs.getBool('capture.showRecordedToast'), isFalse);
  });
}
