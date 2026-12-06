import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../import/domain/parsed_entry.dart';
import '../../merchant_rules/domain/merchant_key.dart';
import '../../merchant_rules/domain/merchant_rules_repository.dart';
import '../../transactions/domain/transaction.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'capture_account_resolver.dart';
import 'capture_category_resolver.dart';
import 'captured_entry_parser.dart';
import 'captured_payment.dart';

/// Чем закончилась обработка автозахваченной оплаты.
enum CaptureOutcome {
  /// Создана подтверждённая операция.
  recorded,

  /// Создан черновик.
  drafted,

  /// Повтор по `id` подтвердил ранее созданный черновик.
  confirmedExisting,

  /// Пользователь выбрал в окошке другую категорию для уже записанной оплаты.
  recategorized,

  /// Пользователь подписал в окошке уже записанную оплату — изменилась только
  /// заметка.
  noteUpdated,

  /// Уже записано (тот же `id` или та же покупка от другого триггера).
  duplicate,

  /// Пуш не распознан — ничего не сохранено.
  unrecognized,

  /// Нет ни одного счёта — ничего не сохранено.
  noAccount,
}

/// Единая логика сохранения автозаписи: iOS «входящие» и Android-пуши.
@lazySingleton
class SaveCapturedPayment {
  SaveCapturedPayment(
    this._transactions,
    this._entries,
    this._accounts,
    this._categories,
    this._rules,
  );

  final TransactionsRepository _transactions;
  final CapturedEntryParser _entries;
  final CaptureAccountResolver _accounts;
  final CaptureCategoryResolver _categories;
  final MerchantRulesRepository _rules;

  /// Пометка черновика, у которого «Кошелёк» не передал сумму.
  static const String missingAmountNote = 'уточнить сумму';

  /// Окно, в котором одна и та же покупка может прийти от двух триггеров.
  static const Duration twinWindow = Duration(minutes: 5);

  /// [confirmByRule] — `false` для Android: правило даёт только подсказку.
  Future<CaptureOutcome> call(
    CapturedPayment payment, {
    bool confirmByRule = true,
  }) async {
    final Transaction? existing = await _transactions.findByImportHash(
      hashOf(payment),
    );
    if (existing != null) return _repeat(existing, payment);

    final ParsedEntry? entry = _entries.toEntry(payment);
    if (entry == null) return CaptureOutcome.unrecognized;
    if (await _hasTwin(entry)) return CaptureOutcome.duplicate;

    final int? accountId = await _accounts.resolve(payment);
    if (accountId == null) return CaptureOutcome.noAccount;

    final bool isWallet = payment.kind == CaptureKind.wallet;
    final String? merchant =
        _filled(payment.merchant) ?? (isWallet ? null : entry.description);
    final CategoryDecision category = await _categories.decide(
      payment: payment,
      entry: entry,
      merchantKey: MerchantKey.normalize(merchant ?? ''),
      confirmByRule: confirmByRule,
    );
    final bool noAmount = entry.amountMinor == 0;
    final bool confirmed = category.isDecided && !noAmount;

    await _transactions.createTransaction(
      accountId: accountId,
      categoryId: category.categoryId,
      amountMinor: entry.amountMinor,
      type: entry.type,
      date: entry.date,
      merchant: merchant,
      note: noAmount
          ? missingAmountNote
          : (_filled(payment.note) ?? (isWallet ? null : entry.description)),
      importHash: hashOf(payment),
      status: confirmed ? TransactionStatus.confirmed : TransactionStatus.draft,
      source: isWallet
          ? TransactionSource.walletPay
          : TransactionSource.autoPush,
    );
    if (category.isDecided) await _learn(payment, category.categoryId!);
    return confirmed ? CaptureOutcome.recorded : CaptureOutcome.drafted;
  }

  /// Хэш автозаписи в `importHash`: по нему ловится повтор того же `id`.
  static String hashOf(CapturedPayment payment) => 'cap:${payment.id}';

  /// Повтор `id`: заметка из окошка и/или категория. Категорию черновика
  /// подтверждаем; у подтверждённой записи меняем, только если её выбрал
  /// пользователь («Другая категория» в окошке).
  Future<CaptureOutcome> _repeat(
    Transaction existing,
    CapturedPayment p,
  ) async {
    if (existing.amountMinor <= 0) return CaptureOutcome.duplicate;
    final bool noted = await _applyNote(existing, p);
    final CaptureOutcome category = await _applyCategory(existing, p);
    if (category != CaptureOutcome.duplicate || !noted) return category;
    return CaptureOutcome.noteUpdated;
  }

  /// Новая заметка из окошка → в операцию. `true`, если что-то изменилось.
  Future<bool> _applyNote(Transaction existing, CapturedPayment p) async {
    final String? note = _filled(p.note);
    if (note == null || note == existing.note) return false;
    await _transactions.updateTransaction(existing.copyWith(note: note));
    return true;
  }

  Future<CaptureOutcome> _applyCategory(
    Transaction existing,
    CapturedPayment p,
  ) async {
    final bool isDraft = existing.status == TransactionStatus.draft;
    if (!isDraft && p.decidedBy != CaptureDecider.user) {
      return CaptureOutcome.duplicate;
    }
    final int? categoryId = await _categories.chosenByUser(p, existing.type);
    if (categoryId == null) return CaptureOutcome.duplicate;
    if (!isDraft && existing.categoryId == categoryId) {
      return CaptureOutcome.duplicate;
    }

    await _transactions.confirmDraft(existing.id, categoryId: categoryId);
    await _learn(p, categoryId);
    return isDraft
        ? CaptureOutcome.confirmedExisting
        : CaptureOutcome.recategorized;
  }

  /// Та же покупка от другого триггера: сумма и тип совпали, не из выписки.
  Future<bool> _hasTwin(ParsedEntry entry) async {
    final List<Transaction> near = await _transactions.findInRange(
      from: entry.date.subtract(twinWindow),
      to: entry.date.add(twinWindow),
    );
    return near.any(
      (Transaction t) =>
          t.amountMinor == entry.amountMinor &&
          t.type == entry.type &&
          t.source != TransactionSource.import,
    );
  }

  /// `remember` + категория + продавец → правило «место → категория».
  Future<void> _learn(CapturedPayment payment, int categoryId) async {
    if (!payment.remember) return;
    final String key = MerchantKey.normalize(payment.merchant ?? '');
    if (key.isEmpty) return;
    await _rules.remember(key: key, categoryId: categoryId);
  }

  static String? _filled(String? value) {
    final String? v = value?.trim();
    return (v == null || v.isEmpty) ? null : v;
  }
}
