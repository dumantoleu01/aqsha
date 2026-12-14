// Apps Script внутри Google Таблицы «Aqsha — отзывы».
// Принимает отзыв от Cloudflare Worker и дописывает строку на лист «Отзывы».
// SECRET — тот же, что секрет SHEET_SECRET у Worker.

const SECRET = 'ВСТАВЬТЕ_СЕКРЕТ';
const SHEET = 'Отзывы';
const HEADER = ['Дата', 'Тип', 'Текст', 'Контакт', 'Устройство', 'Система', 'Версия', 'Язык', 'Статус'];
const KINDS = { bug: 'Ошибка', idea: 'Идея', other: 'Другое' };

function doPost(e) {
  const data = JSON.parse(e.postData.contents);
  if (data.secret !== SECRET) return answer(false);
  sheet_().appendRow([
    new Date(),
    KINDS[data.kind] || data.kind,
    plain_(data.text),
    plain_(data.contact || ''),
    plain_(data.device),
    plain_(data.system),
    plain_(data.appVersion),
    plain_(data.language),
    'новый',
  ]);
  return answer(true);
}

/** Лист «Отзывы» с шапкой; нет — создаёт. */
function sheet_() {
  const book = SpreadsheetApp.getActiveSpreadsheet();
  const sheet = book.getSheetByName(SHEET) || book.insertSheet(SHEET);
  if (sheet.getLastRow() === 0) {
    sheet.appendRow(HEADER);
    sheet.setFrozenRows(1);
    sheet.getRange(1, 1, 1, HEADER.length).setFontWeight('bold');
  }
  return sheet;
}

/** Текст «=…», «+…», «-…», «@…» таблица приняла бы за формулу — экранируем. */
function plain_(value) {
  const text = String(value || '');
  return /^[=+\-@]/.test(text) ? "'" + text : text;
}

function answer(ok) {
  return ContentService.createTextOutput(JSON.stringify({ ok: ok }))
    .setMimeType(ContentService.MimeType.JSON);
}
