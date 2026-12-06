import 'package:equatable/equatable.dart';

import '../../../core/enums.dart';
import '../../categories/domain/category.dart';
import 'transaction_input.dart';

/// Только что записанная операция — для экрана «Записано»:
/// «−2 500 ₸ · Кофе».
class SavedEntry extends Equatable {
  const SavedEntry({
    required this.type,
    required this.amountMinor,
    this.note,
    this.category,
  });

  /// Из сохранённого ввода [input]; категория — из [categories] формы.
  factory SavedEntry.of(TransactionInput input, List<Category> categories) =>
      SavedEntry(
        type: input.type,
        amountMinor: input.amountMinor,
        note: input.note,
        category: input.isTransfer
            ? null
            : categories
                  .where((Category c) => c.id == input.categoryId)
                  .firstOrNull,
      );

  final EntryType type;
  final int amountMinor;
  final String? note;

  /// У перевода категории нет.
  final Category? category;

  @override
  List<Object?> get props => <Object?>[type, amountMinor, note, category];
}
