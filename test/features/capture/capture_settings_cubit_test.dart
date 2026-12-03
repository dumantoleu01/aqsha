import 'package:aqsha/features/capture/data/capture_settings_repository_impl.dart';
import 'package:aqsha/features/capture/domain/capture_settings.dart';
import 'package:aqsha/features/capture/presentation/cubit/capture_settings_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late CaptureSettingsRepositoryImpl repo;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    repo = CaptureSettingsRepositoryImpl(await SharedPreferences.getInstance());
  });

  test('стартует с текущих настроек', () async {
    final CaptureSettingsCubit cubit = CaptureSettingsCubit(repo);
    expect(cubit.state, const CaptureSettings());
    await cubit.close();
  });

  test('режим окошка и «Записано» сохраняются и приходят в стрим', () async {
    final CaptureSettingsCubit cubit = CaptureSettingsCubit(repo);
    final Future<void> states = expectLater(
      cubit.stream,
      emitsInOrder(<CaptureSettings>[
        const CaptureSettings(popupMode: CapturePopupMode.choice),
        const CaptureSettings(
          popupMode: CapturePopupMode.choice,
          showRecordedToast: false,
        ),
      ]),
    );
    await cubit.setPopupMode(CapturePopupMode.choice);
    await cubit.setShowRecordedToast(false);
    await states;
    expect(repo.current.popupMode, CapturePopupMode.choice);
    expect(repo.current.showRecordedToast, isFalse);
    await cubit.close();
  });
}
