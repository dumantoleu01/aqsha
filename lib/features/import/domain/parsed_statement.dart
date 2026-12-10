import 'package:freezed_annotation/freezed_annotation.dart';

import 'parsed_entry.dart';

part 'parsed_statement.freezed.dart';

/// Чья выписка — для имени нового счёта («Freedom ••1707»).
enum StatementBank {
  kaspi('Kaspi'),
  halyk('Halyk'),
  freedom('Freedom');

  const StatementBank(this.label);

  /// Как банк называется в имени счёта.
  final String label;
}

/// Выписка по картам: у Freedom в одном PDF несколько карт, у Kaspi — одна
/// карта с цифрами и остатками, у Halyk — одна карта без цифр.
@freezed
abstract class ParsedStatement with _$ParsedStatement {
  const ParsedStatement._();

  const factory ParsedStatement({
    required StatementBank bank,
    required List<StatementCard> cards,
  }) = _ParsedStatement;

  /// Все строки всех карт подряд.
  List<ParsedEntry> get entries => <ParsedEntry>[
    for (final StatementCard c in cards) ...c.entries,
  ];
}

/// Одна карта выписки: последние цифры, продукт («Super Card»), остаток в
/// тенге на конец выписки, остаток на начало первого дня [periodStart] (до
/// его операций; пишет Kaspi) и строки в тенге. Чего банк не пишет — `null`.
@freezed
abstract class StatementCard with _$StatementCard {
  const StatementCard._();

  const factory StatementCard({
    String? lastDigits,
    String? product,
    int? balanceMinor,
    DateTime? periodStart,
    int? openingMinor,
    required List<ParsedEntry> entries,
  }) = _StatementCard;

  /// «••1707»; без цифр — `null`.
  String? get digitsLabel => lastDigits == null ? null : '••$lastDigits';
}
