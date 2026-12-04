import 'dart:convert';

import 'package:aqsha/features/home_widget/domain/home_widget_gateway.dart';

/// Запоминает опубликованные снимки.
class FakeHomeWidgetGateway implements HomeWidgetGateway {
  final List<Map<String, Object?>> published = <Map<String, Object?>>[];

  Map<String, Object?> get last => published.last;

  @override
  Future<void> publish(String snapshotJson) async =>
      published.add(jsonDecode(snapshotJson) as Map<String, Object?>);
}
