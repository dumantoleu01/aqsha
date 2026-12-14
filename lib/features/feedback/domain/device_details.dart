import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_details.freezed.dart';

/// С какого телефона пришёл отзыв — колонки таблицы отзывов.
@freezed
abstract class DeviceDetails with _$DeviceDetails {
  const factory DeviceDetails({
    /// «iPhone 15 Pro», «Samsung SM-A546E».
    required String model,

    /// «iOS 26.1», «Android 15 (SDK 35)».
    required String system,

    /// Версия и номер сборки Aqsha: «1.0.0 (12)».
    required String appVersion,
  }) = _DeviceDetails;
}

/// Откуда берутся [DeviceDetails]: на телефоне — плагины, в тестах — заглушка.
abstract interface class DeviceDetailsSource {
  Future<DeviceDetails> read();
}
