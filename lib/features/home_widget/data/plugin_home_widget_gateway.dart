import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';
import 'package:injectable/injectable.dart';

import '../domain/home_widget_gateway.dart';

/// Виджеты через `home_widget`. Работают на Android. На iPhone виджету
/// нужен App Group, а он ломает подпись бесплатным профилем, поэтому iOS
/// выключен флагом [iosEnabled] (как включить — `docs/ios-widget.md`).
@LazySingleton(as: HomeWidgetGateway)
class PluginHomeWidgetGateway implements HomeWidgetGateway {
  /// Ключ снимка в хранилище виджетов (читают Kotlin и Swift).
  static const String dataKey = 'aqsha_widget';

  /// Провайдеры виджетов Android: малый «Сегодня» и средний «Месяц».
  static const List<String> androidProviders = <String>[
    'kz.aqsha.aqsha.widget.TodayWidgetProvider',
    'kz.aqsha.aqsha.widget.MonthWidgetProvider',
  ];

  /// iOS: включить после настройки App Group и target «AqshaWidget».
  static const bool iosEnabled = false;
  static const String iosAppGroupId = 'group.kz.aqsha.aqsha';

  /// `kind` виджетов WidgetKit (`ios/AqshaWidget/AqshaWidget.swift`).
  static const List<String> iosKinds = <String>[
    'AqshaTodayWidget',
    'AqshaMonthWidget',
  ];

  bool _iosGroupSet = false;

  @override
  Future<void> publish(String snapshotJson) async {
    if (kIsWeb) return;
    try {
      switch (defaultTargetPlatform) {
        case TargetPlatform.android:
          await HomeWidget.saveWidgetData<String>(dataKey, snapshotJson);
          for (final String provider in androidProviders) {
            await HomeWidget.updateWidget(qualifiedAndroidName: provider);
          }
        case TargetPlatform.iOS when iosEnabled:
          await _publishIos(snapshotJson);
        default:
          return;
      }
    } on MissingPluginException {
      return;
    } on PlatformException catch (e) {
      debugPrint('Виджет не обновлён: ${e.code} ${e.message}');
    }
  }

  Future<void> _publishIos(String snapshotJson) async {
    if (!_iosGroupSet) {
      await HomeWidget.setAppGroupId(iosAppGroupId);
      _iosGroupSet = true;
    }
    await HomeWidget.saveWidgetData<String>(dataKey, snapshotJson);
    for (final String kind in iosKinds) {
      await HomeWidget.updateWidget(iOSName: kind);
    }
  }
}
