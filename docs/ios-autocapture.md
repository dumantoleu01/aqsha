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
  "decidedBy": "user"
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

## 2. Снимок: `capture_snapshot.json` (пишет Flutter после каждого изменения, читает Swift)

```json
{
  "version": 1,
  "lang": "ru",
  "popupMode": "snippet",
  "showRecordedToast": true,
  "theme": "system",
  "categories": [
    { "id": 1, "name": "Продукты", "symbol": "cart.fill", "color": 4283215696, "usage": 12 }
  ],
  "rules": [ { "key": "magnum", "categoryId": 1 } ],
  "keywords": [ { "key": "magnum", "categoryId": 1 } ]
}
```

- `categories` — только расходные и не архивные, по убыванию `usage` (сколько подтверждённых трат за 90 дней), имя на языке `lang`.
- `rules` — запомненные места: совпадение по **ключу целиком**.
- `keywords` — подсказки из `category_matcher` (уже с id категорий): совпадение, если ключ **содержится** в ключе продавца.
- `popupMode`: `snippet` (карточка с кнопками, iOS 26+), `choice` (системный список, iOS 26+), `none` (только черновик). Переключатель нужен для Фазы 0.

## 3. Ключ продавца (одинаково в Dart и Swift)

`нижний регистр → всё, что не буква и не цифра, заменить пробелом → схлопнуть пробелы → trim`.
`"MAGNUM Cash&Carry #12"` → `"magnum cash carry 12"`.
