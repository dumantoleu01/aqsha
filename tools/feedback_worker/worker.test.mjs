// Тесты Worker без сети: `node --test` в этой папке.
import { test } from 'node:test';
import assert from 'node:assert/strict';
import worker from './worker.js';

const env = {
  TELEGRAM_BOT_TOKEN: 'bot-token',
  TELEGRAM_CHAT_ID: '42',
  SHEET_WEBHOOK_URL: 'https://script.test/exec',
  SHEET_SECRET: 'secret',
};

const good = {
  kind: 'bug',
  text: '  Не грузится выписка Kaspi ',
  contact: '@aidos',
  language: 'kk',
  device: 'iPhone 15 Pro',
  system: 'iOS 26.1',
  appVersion: '1.0.0 (12)',
};

/** Подменяет fetch: запоминает вызовы, отвечает по [answers] (url → Response). */
function stubFetch(answers) {
  const calls = [];
  globalThis.fetch = async (url, init) => {
    calls.push({ url, body: JSON.parse(init.body) });
    const answer = answers[url.startsWith('https://api.telegram.org') ? 'telegram' : 'sheet'];
    return answer();
  };
  return calls;
}

const ok = () => new Response(JSON.stringify({ ok: true }), { status: 200 });
const down = () => new Response('oops', { status: 500 });

const post = (body, path = '/feedback') =>
  new Request(`https://w.test${path}`, { method: 'POST', body: JSON.stringify(body) });

test('отзыв пишется в таблицу и приходит в Telegram', async () => {
  const calls = stubFetch({ telegram: ok, sheet: ok });

  const res = await worker.fetch(post(good), env);

  assert.equal(res.status, 204);
  const sheet = calls.find((c) => c.url === 'https://script.test/exec');
  assert.deepEqual(sheet.body, {
    secret: 'secret',
    kind: 'bug',
    text: 'Не грузится выписка Kaspi',
    contact: '@aidos',
    language: 'kk',
    device: 'iPhone 15 Pro',
    system: 'iOS 26.1',
    appVersion: '1.0.0 (12)',
  });
  const tg = calls.find((c) => c.url === 'https://api.telegram.org/botbot-token/sendMessage');
  assert.equal(tg.body.chat_id, '42');
  assert.match(tg.body.text, /Ошибка/);
  assert.match(tg.body.text, /Не грузится выписка Kaspi/);
  assert.match(tg.body.text, /iPhone 15 Pro · iOS 26\.1 · Aqsha 1\.0\.0 \(12\)/);
  assert.doesNotMatch(tg.body.text, /не записалось/);
});

test('таблица недоступна — Telegram всё равно получает и предупреждает', async () => {
  const calls = stubFetch({ telegram: ok, sheet: down });

  const res = await worker.fetch(post(good), env);

  assert.equal(res.status, 204);
  const tg = calls.find((c) => c.url.startsWith('https://api.telegram.org'));
  assert.match(tg.body.text, /в таблицу не записалось/);
});

test('неверный секрет таблицы ({ok:false}) — считается сбоем таблицы', async () => {
  const calls = stubFetch({
    telegram: ok,
    sheet: () => new Response(JSON.stringify({ ok: false }), { status: 200 }),
  });

  await worker.fetch(post(good), env);

  const tg = calls.find((c) => c.url.startsWith('https://api.telegram.org'));
  assert.match(tg.body.text, /в таблицу не записалось/);
});

test('и таблица, и Telegram недоступны — 502, приложение покажет ошибку', async () => {
  stubFetch({ telegram: down, sheet: down });

  const res = await worker.fetch(post(good), env);

  assert.equal(res.status, 502);
});

test('пустой текст, чужой тип или не JSON — 400 и ничего не отправляется', async () => {
  const calls = stubFetch({ telegram: ok, sheet: ok });

  const empty = await worker.fetch(post({ ...good, text: '   ' }), env);
  const kind = await worker.fetch(post({ ...good, kind: 'hack' }), env);
  const junk = await worker.fetch(
    new Request('https://w.test/feedback', { method: 'POST', body: 'not json' }),
    env,
  );

  assert.deepEqual([empty.status, kind.status, junk.status], [400, 400, 400]);
  assert.equal(calls.length, 0);
});

test('длинный текст обрезается до 2000 символов', async () => {
  const calls = stubFetch({ telegram: ok, sheet: ok });

  await worker.fetch(post({ ...good, text: 'а'.repeat(5000) }), env);

  const sheet = calls.find((c) => c.url === 'https://script.test/exec');
  assert.equal(sheet.body.text.length, 2000);
});

test('другие адреса и методы — 404', async () => {
  stubFetch({ telegram: ok, sheet: ok });

  const get = await worker.fetch(new Request('https://w.test/feedback'), env);
  const other = await worker.fetch(post(good, '/admin'), env);

  assert.deepEqual([get.status, other.status], [404, 404]);
});

test('лимит частоты превышен — 429 и ничего не отправляется', async () => {
  const calls = stubFetch({ telegram: ok, sheet: ok });
  const limited = { ...env, FEEDBACK_LIMIT: { limit: async () => ({ success: false }) } };

  const res = await worker.fetch(post(good), limited);

  assert.equal(res.status, 429);
  assert.equal(calls.length, 0);
});
