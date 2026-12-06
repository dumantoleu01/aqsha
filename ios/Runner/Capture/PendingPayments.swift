import Foundation

/// Оплата, которая ждёт выбора категории в окошке. Живёт в UserDefaults,
/// потому что окошко перерисовывается заново после каждого нажатия.
struct PendingPayment: Codable {
  var record: InboxRecord
  var title: String
  var subtitle: String
  var amountText: String
  var suggestedId: Int?
  var chosenId: Int?
  /// Категорию поставило запомненное правило места, а не пользователь.
  var ruleMatched: Bool?
  /// Пользователь нажал «Другая категория» — показываем выбор снова.
  var editing: Bool?
  /// Страница категорий в окошке («Ещё» / «Назад»), 0 — первая.
  var page: Int?
}

enum PendingPayments {
  private static let prefix = "capture.pending."

  static func save(_ payment: PendingPayment) {
    guard let data = try? JSONEncoder().encode(payment) else { return }
    UserDefaults.standard.set(data, forKey: prefix + payment.record.id)
  }

  static func load(_ id: String) -> PendingPayment? {
    guard let data = UserDefaults.standard.data(forKey: prefix + id) else { return nil }
    return try? JSONDecoder().decode(PendingPayment.self, from: data)
  }
}

/// Строки окошка на языке приложения (kk / ru).
struct CaptureText {
  let kk: Bool

  init(lang: String?) { kk = lang == "kk" }

  var whereTo: String { kk ? "Қай санатқа?" : "Куда отнести?" }
  var hint: String { kk ? "ұсыныс" : "подсказка" }
  var more: String { kk ? "Тағы" : "Ещё" }
  var savedDraft: String { kk ? "Aqsha-ға жазылды — санатын кейін таңдаңыз" : "Записано в Aqsha — категорию выберете позже" }
  var notRecognized: String { kk ? "Төлем табылмады" : "Оплата не распознана" }
  var otherCategory: String { kk ? "Басқа санат" : "Другая категория" }
  var onlyThisPayment: String { kk ? "Тек осы төлемге" : "Только для этой оплаты" }
  var back: String { kk ? "Артқа" : "Назад" }
  var applePay: String { kk ? "Apple Pay төлемі" : "Оплата Apple Pay" }
  var notePrompt: String {
    kk ? "Не сатып алдыңыз? Мысалы: бензин, анама сыйлық" : "Что купили? Например: бензин, подарок маме"
  }

  func page(_ number: Int, of total: Int) -> String { "\(number) / \(total)" }

  func usually(_ category: String) -> String {
    kk ? "Әдетте мұнда «\(category)». Басқаға төледіңіз бе?" : "Обычно здесь «\(category)». Платили за другое?"
  }

  func recorded(_ category: String) -> String {
    kk ? "Жазылды: «\(category)»" : "Записано в «\(category)»"
  }

  func remembered(_ merchant: String) -> String {
    kk ? "\(merchant) есте сақталды — келесі жолы сұрамаймыз" : "\(merchant) запомнен — в следующий раз без вопросов"
  }

  func ask(_ amount: String) -> String {
    kk ? "\(amount) — қай санатқа?" : "Куда отнести \(amount)?"
  }
}

enum MoneyText {
  static func format(_ amount: Double?, expense: Bool = true) -> String {
    guard let amount, amount > 0 else { return "—" }
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    formatter.groupingSeparator = " "
    formatter.maximumFractionDigits = amount.rounded() == amount ? 0 : 2
    let number = formatter.string(from: NSNumber(value: amount)) ?? "\(amount)"
    return (expense ? "− " : "+ ") + number + " ₸"
  }
}
