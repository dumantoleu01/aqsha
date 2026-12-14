# Сервер «Обратной связи» Aqsha

Приложение → **Cloudflare Worker** → строка в **Google Таблице** + уведомление
в **Telegram**. Всё бесплатно. Токены лежат только в секретах Worker — в
приложении их нет, достать из сборки нечего.

Делается один раз, ~20 минут. Понадобятся: Telegram, Google-аккаунт,
аккаунт Cloudflare (бесплатный), Node.js (уже стоит).

## 1. Бот в Telegram

1. Написать [@BotFather](https://t.me/BotFather) → `/newbot` → имя, например
   «Aqsha отзывы», и логин, например `aqsha_feedback_bot`.
2. BotFather пришлёт **токен** вида `123456:ABC…` — это `TELEGRAM_BOT_TOKEN`.
3. Открыть своего бота и нажать **Start** (или написать ему что угодно).
4. Открыть в браузере `https://api.telegram.org/bot<ТОКЕН>/getUpdates` и найти
   `"chat":{"id":123456789` — это `TELEGRAM_CHAT_ID`.

## 2. Google Таблица

1. Создать таблицу «Aqsha — отзывы».
2. **Файл → Настройки → Часовой пояс** → (GMT+05:00) Алматы.
3. Придумать секрет: в терминале `openssl rand -hex 24` — это `SHEET_SECRET`.
4. **Расширения → Apps Script**, стереть всё, вставить `sheets_webhook.gs`,
   вместо `ВСТАВЬТЕ_СЕКРЕТ` — секрет из п. 3. Сохранить.
5. **Начать развёртывание → Новое развёртывание** → тип «Веб-приложение»:
   - Выполнять от имени: **Я**
   - У кого есть доступ: **Все**

   Разрешить доступ к своему аккаунту (Google предупредит, что приложение не
   проверено: «Дополнительно → Перейти»). Скопировать **URL веб-приложения**
   (`https://script.google.com/macros/s/…/exec`) — это `SHEET_WEBHOOK_URL`.

Лист «Отзывы» с шапкой появится сам на первом отзыве. Колонку **Статус**
(«новый» → «в работе», «сделано», «ответил») ведёте вы.

## 3. Cloudflare Worker

```sh
cd tools/feedback_worker
npx wrangler login          # откроет браузер: регистрация / вход в Cloudflare
npx wrangler deploy         # напечатает адрес https://aqsha-feedback.<вы>.workers.dev
npx wrangler secret put TELEGRAM_BOT_TOKEN
npx wrangler secret put TELEGRAM_CHAT_ID
npx wrangler secret put SHEET_WEBHOOK_URL
npx wrangler secret put SHEET_SECRET
```

Адрес из `deploy` вписать в `feedbackServer` в
`lib/features/feedback/data/feedback_server.dart` (без `/feedback` на конце).

## 4. Проверка

```sh
curl -i -X POST https://aqsha-feedback.<вы>.workers.dev/feedback \
  -H 'Content-Type: application/json' \
  -d '{"kind":"idea","text":"Проверка","contact":null,"language":"ru","device":"curl","system":"macOS","appVersion":"0"}'
```

Ответ `204` → в Telegram пришло сообщение, в таблице новая строка.
Если в Telegram пришло «⚠️ в таблицу не записалось» — проверить секрет и URL
Apps Script (после правки скрипта нужно **новое** развёртывание или
«Управление развёртываниями → Изменить → Новая версия»).

## Как это устроено

| Что | Где |
|---|---|
| Контракт запроса | `lib/features/feedback/data/feedback_request.dart` |
| Сервер | `worker.js`, тесты — `node --test` в этой папке |
| Запись в таблицу | `sheets_webhook.gs` (в Apps Script таблицы) |
| Лимит | 5 отзывов в минуту с одного IP (`wrangler.toml`) |

Ответы сервера: `204` — принято; `400` — пустой текст или неверный тип;
`429` — слишком часто; `502` — не записалось ни в таблицу, ни в Telegram
(приложение покажет «Не отправилось»). Если не сработала только таблица,
отзыв всё равно придёт в Telegram с пометкой.
