/// Банк-источник автозаписи и его ключи в `SourceAccounts`.
///
/// Ключ — `MerchantKey.normalize` имени карты в Wallet («Kaspi Gold») или
/// приложения, приславшего пуш («Kaspi.kz»): `CaptureAccountResolver` ищет
/// счёт по `card ?? app`, поэтому один выбор в мастере привязывает оба.
enum CaptureBankSource {
  kaspi(label: 'Kaspi Gold', sourceKeys: <String>['kaspi gold', 'kaspi kz']),
  freedom(label: 'Freedom', sourceKeys: <String>['freedom']);

  const CaptureBankSource({required this.label, required this.sourceKeys});

  /// Как карта называется в Wallet (не переводится).
  final String label;
  final List<String> sourceKeys;
}
