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
    // Заголовок окошка — «Оплата Apple Pay» (пока не написали заметку),
    // магазин и карта — строкой ниже.
    let text = CaptureText(lang: CaptureStore.loadSnapshot()?.lang)
    let subtitle = [merchant.nonBlank, card.nonBlank].compactMap { $0 }.joined(separator: " · ")
    let payment = CaptureFlow.Payment(
      record: record, title: text.applePay, subtitle: subtitle,
      amount: amount, key: MerchantKey.normalize(merchant), keyIsText: false)
    return try await CaptureFlow.run(self, payment)
  }
}

/// «Записать пуш банка в Aqsha» — для автоматизации «Уведомление» (iOS 27+).
@available(iOS 26.0, *)
struct RecordNotificationIntent: AppIntent {
  static let title: LocalizedStringResource = "Записать пуш банка в Aqsha"
  static let description = IntentDescription(
    "Разбирает уведомление Kaspi, Freedom или Halyk и записывает трату. Подключите к автоматизации «Уведомление».")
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

/// Сумма расхода из текста пуша для окошка — те же правила, что в Dart
/// (`PushAmountFinder` и `PushOperationWords` в `lib/features/capture/data/`).
/// `nil` — не расход: доход, код, напоминание, только остаток или нет суммы.
enum PushAmount {
  private enum Kind { case income, expense }

  /// Раньше расходных: «Вы получили перевод» — доход.
  private static let incomeWords = [
    "перевод на карту *", "perevod na kartu *", "пополн", "поступ", "зачисл", "возврат",
    "отмен", "получил", "кешбэк", "кэшбэк", "проценты", "вознагражд", "толықт", "түсті",
    "қайтар", "popolnen", "vozvrat", "zachislen", "received", "refund", "top up", "top-up",
  ]
  private static let expenseWords = [
    "покупк", "оплат", "списан", "снят", "перевод", "перевел", "платеж", "платёж",
    "погашение", "комисси", "чаевые", "сатып ал", "аударым", "төле", "ақша ал", "oplata",
    "pokupka", "perevod", "snyatie", "spisanie", "payment", "purchase", "withdrawal",
  ]

  private static let amount = regex(
    #"(?:([+\-−–—])\s?)?(?<![\d*.,])(\d{1,3}(?:[   ]\d{3})+|\d+)([.,]\d{1,2})?"#
      + #"\s*(?:₸|тенге|тг|kzt|т)(?!\p{L})"#)
  private static let balanceBefore = regex(
    #"(доступн|остат|баланс|лимит|на депозите|на сч[её]те|available|dostupn|ostat|balance)"#
      + #"\P{N}{0,15}$"#)
  private static let notAnOperation = regex(
    #"никому\s+не|nikomu\s+ne|код\s*:?\s*\d{4}|kod\s*:?\s*\d{4}|parol|напоминаем|"#
      + #"выставлен\p{L}*\s+сч|оплатите|превышен|отклонен|"#
      + #"(?:получил\p{L}*|получено|начислено)\s*:?\s*[\d\s.,]*бонус"#)

  static func expense(in text: String) -> Double? {
    let ns = text as NSString
    guard let amount, let balanceBefore, let notAnOperation,
          !found(notAnOperation, in: text) else { return nil }
    for match in amount.matches(in: text, range: NSRange(location: 0, length: ns.length)) {
      let from = max(0, match.range.location - 30)
      let before = ns.substring(with: NSRange(location: from, length: match.range.location - from))
      if found(balanceBefore, in: before) { continue }
      let minor = minorUnits(ns, match)
      if minor <= 0 { continue }
      return kind(ns, match) == .expense ? Double(minor) / 100 : nil
    }
    return nil
  }

  /// Знак у суммы главнее слов; слова — сначала до суммы (после неё бывает реклама).
  private static func kind(_ ns: NSString, _ match: NSTextCheckingResult) -> Kind? {
    let sign = match.range(at: 1)
    if sign.location != NSNotFound { return ns.substring(with: sign) == "+" ? .income : .expense }
    return words(ns.substring(to: match.range.location)) ?? words(ns as String)
  }

  private static func words(_ text: String) -> Kind? {
    let low = text.lowercased()
    if incomeWords.contains(where: low.contains) { return .income }
    if expenseWords.contains(where: low.contains) { return .expense }
    return nil
  }

  private static func minorUnits(_ ns: NSString, _ match: NSTextCheckingResult) -> Int {
    let whole = ns.substring(with: match.range(at: 2)).filter(\.isNumber)
    let fraction = match.range(at: 3)
    let cents = fraction.location == NSNotFound
      ? "00" : String(ns.substring(with: fraction).dropFirst()).padding(toLength: 2, withPad: "0", startingAt: 0)
    return (Int(whole) ?? 0) * 100 + (Int(cents) ?? 0)
  }

  private static func found(_ regex: NSRegularExpression, in text: String) -> Bool {
    regex.firstMatch(in: text, range: NSRange(location: 0, length: (text as NSString).length)) != nil
  }

  private static func regex(_ pattern: String) -> NSRegularExpression? {
    try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive])
  }
}
