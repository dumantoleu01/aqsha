import AppIntents
import Foundation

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
    pending.page = 0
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
    pending.page = 0
    PendingPayments.save(pending)
    CategoryPickerSnippet.reload()
    return .result()
  }
}

/// «Ещё» / «Назад» — следующая страница категорий прямо в окошке.
@available(iOS 26.0, *)
struct ShowCategoriesPageIntent: AppIntent {
  static let title: LocalizedStringResource = "Другие категории"
  static let isDiscoverable = false
  static let supportedModes: IntentModes = .background

  @Parameter(title: "Оплата") var paymentId: String
  @Parameter(title: "Страница") var page: Int

  init() {}

  init(paymentId: String, page: Int) {
    self.paymentId = paymentId
    self.page = page
  }

  func perform() async throws -> some IntentResult {
    guard var pending = PendingPayments.load(paymentId) else { return .result() }
    pending.page = page
    PendingPayments.save(pending)
    CategoryPickerSnippet.reload()
    return .result()
  }
}

/// «Заметка: что купили?» — системный запрос текста; заметка уходит в запись
/// (тот же файл во «входящих», Dart обновит уже созданную операцию).
@available(iOS 26.0, *)
struct AddNoteIntent: AppIntent {
  static let title: LocalizedStringResource = "Заметка к оплате"
  static let isDiscoverable = false
  static let supportedModes: IntentModes = .background

  @Parameter(title: "Оплата") var paymentId: String
  @Parameter(
    title: "Заметка",
    inputOptions: String.IntentInputOptions(capitalizationType: .sentences, autocorrect: true))
  var note: String?

  init() {}

  init(paymentId: String) {
    self.paymentId = paymentId
  }

  func perform() async throws -> some IntentResult {
    guard var pending = PendingPayments.load(paymentId) else { return .result() }
    let text = CaptureText(lang: CaptureStore.loadSnapshot()?.lang)
    let typed: String?
    do {
      typed = try await $note.requestValue(CaptureFlow.dialog(text.notePrompt))
    } catch {
      // Отмена или запрос текста недоступен — окошко остаётся как было.
      CaptureStore.logError("AddNoteIntent", error)
      return .result()
    }
    guard let note = typed.nonBlank, note != pending.record.note else { return .result() }
    pending.record.note = note
    try CaptureStore.write(pending.record)
    PendingPayments.save(pending)
    CategoryPickerSnippet.reload()
    return .result()
  }
}
