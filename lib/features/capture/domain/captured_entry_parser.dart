import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../import/domain/parsed_entry.dart';
import 'bank_push_parser.dart';
import 'captured_payment.dart';

/// Превращает автозахваченную оплату в операцию.
///
/// `wallet` — сумма из `amount` (всегда расход; нет суммы → 0 тиынов),
/// `notification` — текст пуша разбирает парсер банка по `app`.
@lazySingleton
class CapturedEntryParser {
  CapturedEntryParser(this._parsers);

  final List<BankPushParser> _parsers;

  /// `null` — пуш не распознан или банк не поддерживается.
  ParsedEntry? toEntry(CapturedPayment p) => switch (p.kind) {
    CaptureKind.wallet => _wallet(p),
    CaptureKind.notification => _notification(p),
  };

  ParsedEntry _wallet(CapturedPayment p) {
    final double amount = p.amount ?? 0;
    return ParsedEntry(
      date: p.createdAt.toLocal(),
      amountMinor: amount > 0 ? (amount * 100).round() : 0,
      type: EntryType.expense,
      description: _firstFilled(<String?>[p.merchant, p.card]) ?? 'Apple Pay',
    );
  }

  ParsedEntry? _notification(CapturedPayment p) {
    final String app = p.app ?? '';
    for (final BankPushParser parser in _parsers) {
      if (!parser.supports(app)) continue;
      return parser.parse(
        title: p.title ?? '',
        content: <String?>[p.subtitle, p.body]
            .whereType<String>()
            .where((String s) => s.trim().isNotEmpty)
            .join(' '),
        timestamp: p.createdAt.toLocal(),
      );
    }
    return null;
  }

  static String? _firstFilled(List<String?> values) {
    for (final String? v in values) {
      if (v != null && v.trim().isNotEmpty) return v.trim();
    }
    return null;
  }
}
