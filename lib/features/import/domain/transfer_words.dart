import 'parsed_entry.dart';

/// «Точно свой перевод»: между своими счетами, депозит.
final RegExp _own = RegExp(
  r'депозит|между\s+своими|между\s+картами|own\s+funds|own\s+accounts?|'
  r'өз\s+шот|өз\s+карта',
  caseSensitive: false,
  unicode: true,
);

/// «Похоже на перевод»: банк не пишет, чей счёт по ту сторону.
final RegExp _like = RegExp(
  r'с\s+карты\s+на\s+карту|карты\s+другого\s+банка|пополнение\s+с\s+карты|'
  r'перевод\s+на\s+карту|картадан\s+картаға|басқа\s+банк|'
  r'card\s+to\s+card',
  caseSensitive: false,
  unicode: true,
);

/// Строка выписки — перевод между своими счетами (депозит, «между своими
/// счетами»): без пары в предпросмотре галочка снята.
bool isOwnTransfer(ParsedEntry entry) => _own.hasMatch(entry.description);

/// Строка похожа на перевод (свой или «с карты на карту») — может быть
/// стороной перевода между своими картами или банками.
bool looksLikeTransfer(ParsedEntry entry) =>
    looksLikeTransferText(entry.description);

/// Текст (описание строки, заметка или место записи) похож на перевод.
bool looksLikeTransferText(String text) =>
    _own.hasMatch(text) || _like.hasMatch(text);
