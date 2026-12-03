import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/capture_settings.dart';
import '../../domain/capture_settings_repository.dart';

/// Настройки окошка автозаписи на iOS (режим и «Записано»).
@injectable
class CaptureSettingsCubit extends Cubit<CaptureSettings> {
  CaptureSettingsCubit(this._repo) : super(_repo.current) {
    _sub = _repo.watch().listen(emit);
  }

  final CaptureSettingsRepository _repo;
  late final StreamSubscription<CaptureSettings> _sub;

  Future<void> setPopupMode(CapturePopupMode mode) => _repo.setPopupMode(mode);

  Future<void> setShowRecordedToast(bool value) =>
      _repo.setShowRecordedToast(value);

  @override
  Future<void> close() async {
    await _sub.cancel();
    return super.close();
  }
}
