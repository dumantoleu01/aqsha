# Виджеты на рабочем столе — контракт Dart ↔ натив

Этап 8, фаза E (E3). Dart считает цифры и готовит строки, натив только рисует.

- Dart: `lib/features/home_widget/` — `HomeWidgetFigures` (цифры), `homeWidgetSnapshot` (строки
  и цвета), `HomeWidgetSync` (когда обновлять), `PluginHomeWidgetGateway` (`home_widget`).
- Android: `android/app/src/main/kotlin/kz/aqsha/aqsha/widget/` + `res/layout/widget_*.xml`,
  `res/xml/widget_*_info.xml`.
- iOS: `ios/AqshaWidget/` — код готов, но в проект не подключён (см. [ios-widget.md](ios-widget.md)).

## Когда обновляется

При запуске и возврате в приложение, при изменении операций и бюджетов текущего месяца, при
смене стиля, темы и языка — с паузой 0,8 с (частые изменения схлопываются). Android сам
перерисовывает виджеты раз в 30 минут (`updatePeriodMillis`): так после полуночи «Сегодня»
обнуляется, даже если приложение не открывали. На iPhone для этого в таймлайне есть запись
на полночь.

## Снимок: строка JSON под ключом `aqsha_widget`

Android — `HomeWidgetPreferences` (SharedPreferences), iOS — `UserDefaults(suiteName: App Group)`.

```json
{
  "v": 1,
  "lang": "ru",
  "date": "2026-12-17",
  "monthKey": "2026-12",
  "theme": "system",
  "colors": {
    "light": {"surface": 4294967295, "ink": 4278915876, "muted": 4284180608, "accent": 4278879446,
              "accentInk": 4278206590, "onAccent": 4294967295, "track": 4293586168, "error": 4292426314},
    "dark":  {"…": "те же ключи"}
  },
  "today": {
    "label": "Сегодня", "value": "6 640 ₸", "zero": "0 ₸",
    "footer": "из ≈ 8 016 ₸", "nextFooter": "из ≈ 8 114 ₸",
    "progress": 0.83, "over": false
  },
  "month": {
    "title": "Декабрь", "days": "17 из 31 дня",
    "spentLabel": "Потрачено", "spent": "186 400 ₸",
    "leftLabel": "Осталось", "left": "113 600 ₸", "over": false,
    "progress": 0.62, "pace": 0.548,
    "footerLeft": "бюджет 300 000 ₸", "footerRight": "≈ 7 573 ₸ в день"
  }
}
```

| Поле | Смысл |
|---|---|
| `date` | «сегодня» снимка. Не совпадает с сегодняшним днём → «Сегодня» показывает `zero`; если снимок вчерашний — с `nextFooter` (можно на сегодня, если вчера больше не тратили), старше — без подписи |
| `theme` | `system` / `light` / `dark`; `system` — натив сам берёт ночной режим телефона |
| `colors.*` | цвета выбранного стиля (`SkinTokens`), ARGB как `Color.toARGB32()` |
| `today.progress` | потрачено / «можно сегодня», 0…1; `-1` — считать не из чего (нет ни бюджетов, ни дохода) → полосы нет |
| `today.over` | потратили больше, чем можно сегодня → полоса цветом ошибки |
| `month.leftLabel`, `left` | «Осталось» / «Перерасход» и сумма — только с общим бюджетом месяца, иначе пусто |
| `month.progress` | с бюджетом — потрачено / бюджет; без него — доля прошедших дней месяца |
| `month.pace` | риска темпа (доля прошедших дней); `-1` — без бюджета риски нет |
| `month.footerRight` | с бюджетом — «≈ N ₸ в день» (остаток поровну на оставшиеся дни), без — «в среднем N ₸ в день» |

Суммы — целые тенге (тиыны в виджете — шум). Строки — из `lib/l10n/app_*.arb` (`widget*`).
