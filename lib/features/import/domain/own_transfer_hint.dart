import 'parsed_entry.dart';

final RegExp _ownTransfer = RegExp(
  r'депозит|между\s+своими|между\s+картами|own\s+funds',
  caseSensitive: false,
  unicode: true,
);

/// Строка выписки похожа на перевод между своими счетами (депозит,
/// «между своими счетами») — в предпросмотре импорта галочка снята.
bool isOwnTransfer(ParsedEntry entry) =>
    _ownTransfer.hasMatch(entry.description);
