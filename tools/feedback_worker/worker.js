// Сервер отзывов Aqsha (Cloudflare Worker).
// Приложение шлёт POST /feedback с JSON (lib/features/feedback/data/
// feedback_request.dart); Worker пишет строку в Google Таблицу и присылает
// уведомление в Telegram. Токены — только здесь, в секретах Worker.

const KINDS = { bug: 'Ошибка', idea: 'Идея', other: 'Другое' };
const ICONS = { bug: '🐞', idea: '💡', other: '💬' };
const MAX_TEXT = 2000;
const MAX_CONTACT = 100;
const MAX_SHORT = 80;

export default {
  async fetch(request, env) {
    const { pathname } = new URL(request.url);
    if (request.method !== 'POST' || pathname !== '/feedback') {
      return new Response('Not found', { status: 404 });
    }
    if (!(await withinLimit(request, env))) {
      return new Response('Too many requests', { status: 429 });
    }
    const feedback = clean(await readJson(request));
    if (!feedback) return new Response('Bad feedback', { status: 400 });

    const stored = await toSheet(feedback, env);
    const notified = await toTelegram(feedback, stored, env);
    if (!stored && !notified) return new Response('Not stored', { status: 502 });
    return new Response(null, { status: 204 });
  },
};

/** Не больше 5 отзывов в минуту с одного адреса (привязка FEEDBACK_LIMIT). */
async function withinLimit(request, env) {
  if (!env.FEEDBACK_LIMIT) return true;
  const key = request.headers.get('CF-Connecting-IP') ?? 'unknown';
  const { success } = await env.FEEDBACK_LIMIT.limit({ key });
  return success;
}

async function readJson(request) {
  try {
    return await request.json();
  } catch {
    return null;
  }
}

/** Проверяет и обрезает поля; не годится — null. */
function clean(body) {
  if (!body || typeof body !== 'object' || !(body.kind in KINDS)) return null;
  const text = short(body.text, MAX_TEXT);
  if (!text) return null;
  return {
    kind: body.kind,
    text,
    contact: short(body.contact, MAX_CONTACT) || null,
    language: short(body.language, 8),
    device: short(body.device, MAX_SHORT),
    system: short(body.system, MAX_SHORT),
    appVersion: short(body.appVersion, MAX_SHORT),
  };
}

function short(value, max) {
  return typeof value === 'string' ? value.trim().slice(0, max) : '';
}

/** Строка в Google Таблицу через Apps Script (sheets_webhook.gs). */
async function toSheet(feedback, env) {
  try {
    const res = await fetch(env.SHEET_WEBHOOK_URL, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ secret: env.SHEET_SECRET, ...feedback }),
    });
    if (!res.ok) return false;
    const answer = await res.json();
    return answer.ok === true;
  } catch {
    return false;
  }
}

/** Уведомление в Telegram; [stored] = false — предупредить, что таблицы нет. */
async function toTelegram(feedback, stored, env) {
  try {
    const res = await fetch(
      `https://api.telegram.org/bot${env.TELEGRAM_BOT_TOKEN}/sendMessage`,
      {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          chat_id: env.TELEGRAM_CHAT_ID,
          text: message(feedback, stored),
          disable_web_page_preview: true,
        }),
      },
    );
    return res.ok;
  } catch {
    return false;
  }
}

function message(f, stored) {
  return [
    `${ICONS[f.kind]} ${KINDS[f.kind]} · ${f.language}`,
    '',
    f.text,
    '',
    f.contact ? `Ответить: ${f.contact}` : 'Без контакта',
    `${f.device} · ${f.system} · Aqsha ${f.appVersion}`,
    stored ? '' : '⚠️ в таблицу не записалось — сохраните отсюда',
  ]
    .join('\n')
    .trim();
}
