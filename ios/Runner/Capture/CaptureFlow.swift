import AppIntents
import Foundation

/// Что делать с оплатой: записать по правилу, спросить категорию или
/// просто положить черновик. Общая логика для «Кошелька» и «Уведомления».
@available(iOS 26.0, *)
enum CaptureFlow {
  struct Payment {
    var record: InboxRecord
    let title: String
    let subtitle: String
    let amount: Double?
    /// Нормализованный ключ продавца (для «Кошелька») или текста пуша.
    let key: String
    /// Для пушей правило ищется как подстрока текста, а не целиком.
    let keyIsText: Bool
  }

  static func run<I: AppIntent>(
    _ intent: I,
    _ payment: Payment
  ) async throws -> some IntentResult & ProvidesDialog & ShowsSnippetIntent {
    var record = payment.record
    // Пуш без суммы расхода (реклама, пополнение): отдаём Dart без окошка и без слов.
    if payment.keyIsText && payment.amount == nil {
      try CaptureStore.write(record)
      return .result(dialog: dialog(""), snippetIntent: EmptySnippetIntent())
    }
    let snapshot = CaptureStore.loadSnapshot()
    let text = CaptureText(lang: snapshot?.lang)
    let amountText = MoneyText.format(payment.amount)

    // Приложение ещё ни разу не открывали — категорий нет, только черновик.
    guard let snapshot else {
      try CaptureStore.write(record)
      return .result(dialog: dialog(text.savedDraft), snippetIntent: EmptySnippetIntent())
    }

    if let known = ruleCategory(snapshot, payment) {
      record.categoryId = known.id
      record.decidedBy = "rule"
      try CaptureStore.write(record)
      guard snapshot.showRecordedToast else {
        return .result(dialog: dialog(""), snippetIntent: EmptySnippetIntent())
      }
      guard snapshot.popupMode == "snippet" else {
        let message = "\(payment.title) · \(amountText) — \(text.recorded(known.name))"
        return .result(dialog: dialog(message), snippetIntent: EmptySnippetIntent())
      }
      // «Записано» с кнопкой «Другая категория»: в знакомом месте можно
      // заплатить и за другое.
      PendingPayments.save(PendingPayment(
        record: record, title: payment.title, subtitle: payment.subtitle,
        amountText: amountText, suggestedId: known.id, chosenId: known.id,
        ruleMatched: true, editing: false))
      return .result(
        dialog: dialog("\(payment.title) · \(amountText)"),
        snippetIntent: CategoryPickerSnippet(paymentId: record.id))
    }

    // Черновик пишем сразу: если окошко закроют, оплата не потеряется.
    try CaptureStore.write(record)
    let hasAmount = (payment.amount ?? 0) > 0
    guard hasAmount, snapshot.popupMode != "none", !snapshot.categories.isEmpty else {
      return .result(dialog: dialog(text.savedDraft), snippetIntent: EmptySnippetIntent())
    }

    let suggested = snapshot.suggestedCategory(forKey: payment.key)
    if snapshot.popupMode == "choice" {
      let message = try await askWithChoice(intent, record, snapshot, suggested, amountText, text)
      return .result(dialog: dialog(message), snippetIntent: EmptySnippetIntent())
    }

    PendingPayments.save(PendingPayment(
      record: record, title: payment.title, subtitle: payment.subtitle,
      amountText: amountText, suggestedId: suggested?.id, chosenId: nil))
    return .result(
      dialog: dialog(text.ask(amountText)),
      snippetIntent: CategoryPickerSnippet(paymentId: record.id))
  }

  /// Самые нужные категории: подсказка первой, дальше — по частоте.
  static func topCategories(
    _ snapshot: CaptureSnapshot, suggested: CaptureSnapshot.Category?, limit: Int
  ) -> [CaptureSnapshot.Category] {
    var result = suggested.map { [$0] } ?? []
    for category in snapshot.categories where result.count < limit && category != suggested {
      result.append(category)
    }
    return result
  }

  private static func ruleCategory(
    _ snapshot: CaptureSnapshot, _ payment: Payment
  ) -> CaptureSnapshot.Category? {
    guard payment.keyIsText else { return snapshot.ruleCategory(forKey: payment.key) }
    let padded = " \(payment.key) "
    return snapshot.category(snapshot.rules.first { padded.contains(" \($0.key) ") }?.categoryId)
  }

  private static func askWithChoice<I: AppIntent>(
    _ intent: I,
    _ record: InboxRecord,
    _ snapshot: CaptureSnapshot,
    _ suggested: CaptureSnapshot.Category?,
    _ amountText: String,
    _ text: CaptureText
  ) async throws -> String {
    let categories = topCategories(snapshot, suggested: suggested, limit: 5)
    let options = categories.map { IntentChoiceOption(title: LocalizedStringResource(stringLiteral: $0.name)) }
    let picked = try await intent.requestChoice(
      between: options + [.cancel], dialog: dialog(text.ask(amountText)))
    guard let index = options.firstIndex(of: picked) else { return text.savedDraft }
    var chosen = record
    chosen.categoryId = categories[index].id
    chosen.decidedBy = "user"
    try CaptureStore.write(chosen)
    return text.recorded(categories[index].name)
  }

  static func dialog(_ message: String) -> IntentDialog {
    IntentDialog(LocalizedStringResource(stringLiteral: message))
  }
}
