import '../../../core/enums.dart';

/// Движение по счёту: сколько и в какую сторону.
typedef BalanceMove = ({int amountMinor, bool incoming});

/// Начальный остаток нового счёта, чтобы после записи [moves] текущий
/// остаток совпал с остатком банка [closingMinor]:
/// начальный = остаток − приход + расход.
int openingBalance(int closingMinor, Iterable<BalanceMove> moves) {
  int balance = closingMinor;
  for (final BalanceMove m in moves) {
    balance += m.incoming ? -m.amountMinor : m.amountMinor;
  }
  return balance;
}

/// Строка выписки как движение по своему счёту.
BalanceMove entryMove(int amountMinor, EntryType type) =>
    (amountMinor: amountMinor, incoming: type == EntryType.income);
