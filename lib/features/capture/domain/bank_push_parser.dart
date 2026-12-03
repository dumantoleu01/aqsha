import '../../import/domain/parsed_entry.dart';

/// Разбор пуш-уведомления конкретного банка в операцию.
abstract interface class BankPushParser {
  /// Подходит ли парсер для приложения (iOS: имя, Android: packageName).
  bool supports(String appOrPackage);

  /// `null` — пуш не платёжный или не распознан.
  ParsedEntry? parse({
    required String title,
    required String content,
    required DateTime timestamp,
  });
}
