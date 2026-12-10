# Автозапись на iPhone — контракт Swift ↔ Flutter

План этапа: `~/ClaudeVault/plans/apps/aqsha/stages/stage-6-ios-autocapture.md`.

Flutter в момент оплаты не запущен. Swift (App Intent «Записать в Aqsha») и Flutter
обмениваются файлами в `Library/Application Support` приложения
(`getApplicationSupportDirectory()` во Flutter = `FileManager.applicationSupportDirectory` в Swift).

## 1. Входящие: `capture_inbox/<epochMillis>-<id>.json` (пишет Swift, читает и удаляет Flutter)

Один файл на оплату, запись атомарная (`Data.write(options: .atomic)`). Flutter читает только `*.json`.

```json
{
  "id": "6F1C…-UUID",
  "kind": "wallet",
  "createdAt": "2026-12-03T14:32:05+05:00",
  "amount": 3500.0,
  "currency": "KZT",
  "merchant": "MAGNUM",
  "card": "Kaspi Gold",
  "app": null,
  "title": null,
  "subtitle": null,
  "body": null,
  "categoryId": 12,
  "remember": true,
  "decidedBy": "user",
  "note": "бензин"
}
```

| Поле | Тип | Смысл |
|---|---|---|
| `id` | string | UUID оплаты. Один и тот же `id` может прийти дважды: сначала без категории, потом с категорией (пользователь выбрал её в окошке после того, как Flutter уже забрал первый файл) |
| `kind` | `wallet` \| `notification` | триггер «Кошелёк» или «Уведомление» |
| `createdAt` | ISO-8601 | время срабатывания |
| `amount` | number \| null | сумма в основных единицах (тенге), только `wallet`. `null` или `0` → черновик «уточнить сумму» |
| `currency` | string \| null | код валюты, если «Команды» его передали |
| `merchant`, `card` | string \| null | продавец и карта из Wallet |
| `app`, `title`, `subtitle`, `body` | string \| null | только `notification`: приложение-источник и текст пуша (разбирает Dart) |
| `categoryId` | int \| null | выбранная категория; `null` — не выбрана (→ черновик) |
| `remember` | bool | сохранить правило «место → категория» |
| `decidedBy` | `user` \| `rule` \| null | кто выбрал категорию: пользователь в окошке или запомненное правило |
| `note` | string \| null | заметка из поля «Заметка: что купили?» в окошке. Может прийти повтором того же `id` уже после записи — тогда Dart обновляет заметку операции (`CaptureOutcome.noteUpdated`), категорию и правило не трогает |

## 2. Снимок: `capture_snapshot.json` (пишет Flutter после каждого изменения, читает Swift)

```json
{
  "version": 1,
  "lang": "ru",
  "popupMode": "snippet",
  "showRecordedToast": true,
  "theme": "system",
  "skin": "tun",
  "palette": {
    "light": { "surface": 4294967295, "ink": 4278915876, "muted": 4284180608, "accent": 4278879446, "accentContainer": 4292734713, "onAccentContainer": 4278929012 },
    "dark":  { "surface": 4279376426, "ink": 4293850111, "muted": 4287272883, "accent": 4283220991, "accentContainer": 4280237913, "onAccentContainer": 4288010751 }
  },
  "categories": [
    { "id": 1, "name": "Продукты", "symbol": "cart.fill", "color": 4279740516, "colorDark": 4281915786, "usage": 12 }
  ],
  "rules": [ { "key": "magnum", "categoryId": 1 } ],
  "keywords": [ { "key": "magnum", "categoryId": 1 }, { "key": "супермаркет*", "categoryId": 1 } ]
}
```

- `categories` — только расходные и не архивные, по убыванию `usage` (сколько подтверждённых трат за 90 дней), имя на языке `lang`.
- `rules` — запомненные места: совпадение по **ключу целиком**.
- `keywords` — слова словаря из `category_matcher` (уже с id категорий), по порядку словаря: совпадение, если слово или фраза есть в ключе продавца **целиком**; `*` в конце — любое окончание (`аптек*` — «аптека», «аптеки»). `toy` не находит «toyota».
- `theme` — тема Aqsha: `system` / `light` / `dark`.
- `skin` — стиль Aqsha: `tun` / `dala` / `pop` / `classic` (`AppSkin.name`).
- `palette` — цвета стиля для окошка, отдельно для светлой (`light`) и тёмной (`dark`) темы: `surface` (фон окошка), `ink` (текст), `muted` (подписи), `accent`, `accentContainer` (подложка акцента), `onAccentContainer` (текст на ней). Все цвета — ARGB `int`, как `Color.toARGB32()` в Dart. У `classic` — цвета прежней темы (`ColorScheme.fromSeed(#1B8E5A)`).
- `color` / `colorDark` категории — уже в оттенках стиля `skin` для светлой и тёмной темы (цвет из палитры Aqsha перекрашивается, свой цвет вне палитры — как есть). У `classic` оба равны цвету из БД.
- Снимок перезаписывается и при смене темы или стиля в «Настройках».
- `popupMode`: `snippet` (карточка с кнопками, iOS 26+), `choice` (системный список, iOS 26+), `none` (только черновик). Переключатель нужен для Фазы 0.

## 3. Ключ продавца (одинаково в Dart и Swift)

`нижний регистр → всё, что не буква и не цифра, заменить пробелом → схлопнуть пробелы → trim`.
`"MAGNUM Cash&Carry #12"` → `"magnum cash carry 12"`.
