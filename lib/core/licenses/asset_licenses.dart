import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Тексты лицензий файлов, которые лежат в приложении.
abstract final class AssetLicenses {
  /// Шрифт Inter — SIL Open Font License 1.1.
  static const String inter = 'assets/licenses/inter_ofl.txt';

  /// Картинки Fluent Emoji 3D — MIT.
  static const String fluentEmoji = 'assets/licenses/fluent_emoji_mit.txt';
}

bool _registered = false;

/// Добавляет лицензии шрифта и картинок к лицензиям пакетов — их видно в
/// «Настройки → Благодарности». Повторный вызов ничего не делает.
void registerAssetLicenses() {
  if (_registered) return;
  _registered = true;
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(<String>[
      'Inter',
    ], await rootBundle.loadString(AssetLicenses.inter));
    yield LicenseEntryWithLineBreaks(<String>[
      'Fluent Emoji',
    ], await rootBundle.loadString(AssetLicenses.fluentEmoji));
  });
}
