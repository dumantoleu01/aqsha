import 'package:drift/drift.dart';

import 'accounts_table.dart';

/// Привязка источника автозаписи (карта Wallet или приложение банка) к счёту.
@DataClassName('SourceAccountRow')
class SourceAccounts extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Нормализованное имя карты или приложения (`MerchantKey.normalize`).
  TextColumn get sourceKey => text().unique()();
  IntColumn get accountId =>
      integer().references(Accounts, #id, onDelete: KeyAction.cascade)();
}
