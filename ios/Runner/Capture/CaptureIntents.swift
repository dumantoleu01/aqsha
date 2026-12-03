import AppIntents
import Foundation

/// «Записать в Aqsha» — подключается к автоматизации «Кошелёк» (Apple Pay).
@available(iOS 26.0, *)
struct RecordPaymentIntent: AppIntent {
  static let title: LocalizedStringResource = "Записать в Aqsha"
  static let description = IntentDescription(
    "Записывает оплату Apple Pay в Aqsha. Подключите к автоматизации «Кошелёк» и включите «Выполнять сразу».")
  static let supportedModes: IntentModes = .background

  @Parameter(title: "Сумма") var amount: Double?
  @Parameter(title: "Продавец") var merchant: String?
  @Parameter(title: "Карта") var card: String?
  @Parameter(title: "Валюта") var currency: String?

  static var parameterSummary: some ParameterSummary {
    Summary("Записать \(\.$amount) · \(\.$merchant) · \(\.$card)") {
      \.$currency
    }
  }

  func perform() async throws -> some IntentResult & ProvidesDialog & ShowsSnippetIntent {
    let record = InboxRecord(
      id: UUID().uuidString, kind: "wallet", createdAt: CaptureStore.nowISO(),
      amount: amount, currency: currency, merchant: merchant, card: card,
      app: nil, title: nil, subtitle: nil, body: nil,
      categoryId: nil, remember: true, decidedBy: nil)
    let payment = CaptureFlow.Payment(
      record: record, title: merchant ?? card ?? "Apple Pay", subtitle: card ?? "",
      amount: amount, key: MerchantKey.normalize(merchant), keyIsText: false)
    return try await CaptureFlow.run(self, payment)
  }
}

/// «Записать пуш банка в Aqsha» — для автоматизации «Уведомление» (iOS 27+).
@available(iOS 26.0, *)
struct RecordNotificationIntent: AppIntent {
  static let title: LocalizedStringResource = "Записать пуш банка в Aqsha"
  static let description = IntentDescription(
    "Разбирает уведомление Kaspi или Freedom и записывает трату. Подключите к автоматизации «Уведомление».")
  static let supportedModes: IntentModes = .background

  @Parameter(title: "Приложение") var app: String?
  @Parameter(title: "Заголовок") var title: String?
  @Parameter(title: "Подзаголовок") var subtitle: String?
  @Parameter(title: "Текст") var body: String?

  static var parameterSummary: some ParameterSummary {
    Summary("Записать пуш \(\.$app): \(\.$title) \(\.$body)") {
      \.$subtitle
    }
  }

  func perform() async throws -> some IntentResult & ProvidesDialog & ShowsSnippetIntent {
    let text = [title, subtitle, body].compactMap { $0 }.joined(separator: " ")
    let record = InboxRecord(
      id: UUID().uuidString, kind: "notification", createdAt: CaptureStore.nowISO(),
      amount: nil, currency: nil, merchant: nil, card: nil,
      app: app, title: title, subtitle: subtitle, body: body,
      categoryId: nil, remember: true, decidedBy: nil)
    // Сумму для окошка достаём здесь; точный разбор пуша делает Dart.
    let amount = PushAmount.expense(in: text)
    let payment = CaptureFlow.Payment(
      record: record, title: title ?? app ?? "Aqsha", subtitle: app ?? "",
      amount: amount, key: MerchantKey.normalize(text), keyIsText: true)
    return try await CaptureFlow.run(self, payment)
  }
}

/// Нажатие на категорию в окошке.
@available(iOS 26.0, *)
struct ChooseCategoryIntent: AppIntent {
  static let title: LocalizedStringResource = "Выбрать категорию"
  static let isDiscoverable = false
  static let supportedModes: IntentModes = .background

  @Parameter(title: "Оплата") var paymentId: String
  @Parameter(title: "Категория") var categoryId: Int

  init() {}

  init(paymentId: String, categoryId: Int) {
    self.paymentId = paymentId
    self.categoryId = categoryId
  }

  func perform() async throws -> some IntentResult {
    guard var pending = PendingPayments.load(paymentId),
          pending.chosenId == nil || pending.editing == true else {
      return .result()
    }
    pending.record.categoryId = categoryId
    pending.record.decidedBy = "user"
    // Сменили категорию в знакомом месте — только эта оплата, правило не трогаем.
    pending.record.remember = pending.ruleMatched != true
    try CaptureStore.write(pending.record)
    pending.chosenId = categoryId
    pending.editing = false
    PendingPayments.save(pending)
    CategoryPickerSnippet.reload()
    return .result()
  }
}

/// «Другая категория» в окошке «Записано» — снова показать выбор.
@available(iOS 26.0, *)
struct EditCategoryIntent: AppIntent {
  static let title: LocalizedStringResource = "Другая категория"
  static let isDiscoverable = false
  static let supportedModes: IntentModes = .background

  @Parameter(title: "Оплата") var paymentId: String

  init() {}

  init(paymentId: String) {
    self.paymentId = paymentId
  }

  func perform() async throws -> some IntentResult {
    guard var pending = PendingPayments.load(paymentId) else { return .result() }
    pending.editing = true
    PendingPayments.save(pending)
    CategoryPickerSnippet.reload()
    return .result()
  }
}

/// «Ещё…» — открыть Aqsha, там черновик и полный список категорий.
@available(iOS 26.0, *)
struct OpenAqshaIntent: AppIntent {
  static let title: LocalizedStringResource = "Открыть Aqsha"
  static let isDiscoverable = false
  static let supportedModes: IntentModes = .foreground

  func perform() async throws -> some IntentResult { .result() }
}

/// Сумма расхода из текста пуша: «… 3 500 ₸», «1 250,50 тг».
enum PushAmount {
  private static let incomeWords = ["пополн", "поступл", "зачисл", "возврат", "толықт", "түсті"]

  static func expense(in text: String) -> Double? {
    let lower = text.lowercased()
    if incomeWords.contains(where: lower.contains) { return nil }
    let pattern = #"(\d[\d\s ]*(?:[.,]\d{1,2})?)\s*(?:₸|тг|тенге|kzt)"#
    guard let regex = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]),
          let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)),
          let range = Range(match.range(at: 1), in: text) else { return nil }
    let digits = text[range]
      .replacingOccurrences(of: "\u{00A0}", with: "")
      .replacingOccurrences(of: " ", with: "")
      .replacingOccurrences(of: ",", with: ".")
    return Double(digits).flatMap { $0 > 0 ? $0 : nil }
  }
}
