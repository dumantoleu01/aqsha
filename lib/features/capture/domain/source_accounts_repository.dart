/// Привязка источника автозаписи (карта Wallet / приложение банка) к счёту.
/// Ключ источника — `MerchantKey.normalize(card ?? app)`.
abstract interface class SourceAccountsRepository {
  Future<int?> findAccountId(String sourceKey);

  /// Создаёт или перепривязывает источник к счёту.
  Future<void> save({required String sourceKey, required int accountId});
}
