import 'dart:ui' show Brightness;

/// Стиль приложения: палитра, формы, шрифт цифр и цвета категорий.
/// Светлую или тёмную тему по-прежнему выбирает «Настройки → Тема»; у
/// стилей с [fixedBrightness] выбора нет.
///
/// Имена — контракт хранения (`shared_preferences`, ключ `app_skin`) и
/// снимка для окошка iOS (`skin`): не переименовывать. Порядок — только
/// порядок в списке «Стиль»: сначала обычные, потом праздничные.
enum AppSkin {
  /// «Түн» — сине-чёрный, небесный акцент. По умолчанию.
  tun,

  /// «Дала» — кремовая бумага и тёплый уголь, терракота, антиква.
  dala,

  /// «Pop» — сочный зелёный, округлые формы.
  pop,

  /// «Қара» — чёрный, лаймовый акцент, шрифт Inter, кнопки-«таблетки».
  qara,

  /// «Классика» — вид Aqsha до стилей.
  classic,

  /// «Жаңа жыл» — ночное небо и золото, снег. Праздничный.
  janaJyl,

  /// «Тәуелсіздік» — небесно-голубой и золото, шаңырақ. Праздничный.
  tauelsizdik;

  /// Стиль по умолчанию.
  static const AppSkin fallback = AppSkin.tun;

  /// Стиль по имени; незнакомое или `null` — [fallback].
  static AppSkin fromName(String? name) {
    for (final AppSkin skin in values) {
      if (skin.name == name) return skin;
    }
    return fallback;
  }

  /// Праздничный: в «Стиле» — отдельным разделом, в свои дни предлагается
  /// баннером на главной.
  bool get isFestive => this == janaJyl || this == tauelsizdik;

  /// «Живой» стиль этапа 9: сумма прокручивается, после записи — экран
  /// «Записано». Прежние стили не меняются.
  bool get isLive => this == qara || isFestive;

  /// Яркость, в которой стиль живёт всегда; `null` — светлая и тёмная.
  /// Белый снег на светлом фоне не виден, а «Қара» задуман чёрным.
  Brightness? get fixedBrightness => switch (this) {
    qara || janaJyl => Brightness.dark,
    _ => null,
  };

  /// Яркость, в которой стиль рисуется, когда тема просит [requested].
  Brightness brightnessFor(Brightness requested) =>
      fixedBrightness ?? requested;
}
