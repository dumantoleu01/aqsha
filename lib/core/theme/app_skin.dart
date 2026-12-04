/// Стиль приложения: палитра, формы, шрифт цифр и цвета категорий.
/// Светлую или тёмную тему по-прежнему выбирает «Настройки → Тема».
///
/// Имена — контракт хранения (`shared_preferences`, ключ `app_skin`) и
/// снимка для окошка iOS (`skin`): не переименовывать. Порядок — только
/// порядок в списке «Стиль».
enum AppSkin {
  /// «Түн» — сине-чёрный, небесный акцент. По умолчанию.
  tun,

  /// «Дала» — кремовая бумага и тёплый уголь, терракота, антиква.
  dala,

  /// «Pop» — сочный зелёный, округлые формы.
  pop,

  /// «Классика» — вид Aqsha до стилей.
  classic;

  /// Стиль по умолчанию.
  static const AppSkin fallback = AppSkin.tun;

  /// Стиль по имени; незнакомое или `null` — [fallback].
  static AppSkin fromName(String? name) {
    for (final AppSkin skin in values) {
      if (skin.name == name) return skin;
    }
    return fallback;
  }
}
