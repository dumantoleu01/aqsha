import '../../../core/enums.dart';
import '../../import/domain/parsed_entry.dart';
import '../domain/bank_push_parser.dart';
import 'push_amount_finder.dart';
import 'push_operation_words.dart';

/// Общая логика разбора пушей: сумма в тенге + знак или слова операции.
///
/// Захватывает только уведомления с суммой и явным признаком операции,
/// чтобы не плодить ложные черновики (баланс, акции, коды, напоминания).
abstract class AmountKeywordPushParser implements BankPushParser {
  const AmountKeywordPushParser();

  /// Подставляется в описание, если у пуша нет ни текста, ни заголовка.
  String get bankName;

  @override
  ParsedEntry? parse({
    required String title,
    required String content,
    required DateTime timestamp,
  }) {
    final String text = '$title $content';
    if (PushOperationWords.isNotAnOperation(text)) return null;
    final PushAmount? amount = PushAmountFinder.first(text);
    if (amount == null) return null;
    final EntryType? type = _typeOf(text, amount);
    if (type == null) return null; // не платёжный пуш — пропускаем

    final String desc = content.trim().isNotEmpty
        ? content.trim()
        : title.trim();
    return ParsedEntry(
      date: timestamp,
      amountMinor: amount.minor,
      type: type,
      description: desc.isEmpty ? bankName : desc,
    );
  }

  /// Знак у суммы главнее слов. Слова ищутся сначала до суммы: после неё
  /// у Halyk идёт реклама («Пользуйтесь Halyk+ и получайте бонусы»).
  static EntryType? _typeOf(String text, PushAmount amount) =>
      switch (amount.sign) {
        PushAmountSign.plus => EntryType.income,
        PushAmountSign.minus => EntryType.expense,
        null =>
          PushOperationWords.typeOf(text.substring(0, amount.start)) ??
              PushOperationWords.typeOf(text),
      };
}
