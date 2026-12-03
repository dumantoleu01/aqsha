/// Как показать место по его ключу (`MerchantKey.normalize` теряет регистр):
/// `"magnum cash carry 12"` → `"Magnum Cash Carry 12"`.
String merchantDisplayName(String key) => key
    .split(' ')
    .where((String w) => w.isNotEmpty)
    .map((String w) => w[0].toUpperCase() + w.substring(1))
    .join(' ');
