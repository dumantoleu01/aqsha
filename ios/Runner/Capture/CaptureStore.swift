import Foundation

/// Запись во «входящие» — контракт с Flutter, см. docs/ios-autocapture.md.
struct InboxRecord: Codable {
  var id: String
  var kind: String
  var createdAt: String
  var amount: Double?
  var currency: String?
  var merchant: String?
  var card: String?
  var app: String?
  var title: String?
  var subtitle: String?
  var body: String?
  var categoryId: Int?
  var remember: Bool
  var decidedBy: String?
  /// Заметка, которую написали в окошке («бензин»).
  var note: String?
}

/// Снимок категорий и правил, который пишет Flutter.
struct CaptureSnapshot: Codable {
  struct Category: Codable, Hashable {
    let id: Int
    let name: String
    let symbol: String
    let color: Int
    /// Цвет категории для тёмной темы стиля (нет в старых снимках).
    let colorDark: Int?
    let usage: Int
  }
  struct KeyRule: Codable {
    let key: String
    let categoryId: Int
  }

  var lang: String = "ru"
  var popupMode: String = "snippet"
  var showRecordedToast: Bool = true
  /// Тема Aqsha: system / light / dark (нет в старых снимках).
  var theme: String?
  /// Стиль Aqsha (tun / dala / pop / classic) и его цвета для окошка.
  var skin: String?
  var palette: SkinPalette?
  var categories: [Category] = []
  var rules: [KeyRule] = []
  var keywords: [KeyRule] = []

  func category(_ id: Int?) -> Category? {
    guard let id else { return nil }
    return categories.first { $0.id == id }
  }

  /// Запомненное место: совпадение ключа целиком.
  func ruleCategory(forKey key: String) -> Category? {
    guard !key.isEmpty else { return nil }
    return category(rules.first { $0.key == key }?.categoryId)
  }

  /// Подсказка по словам словаря — как в Dart (`category_matcher`): слово
  /// или фраза целиком в ключе продавца, «*» в конце — любое окончание
  /// («аптек*» — «аптека», «аптеки»). «toy» не находит «toyota».
  func suggestedCategory(forKey key: String) -> Category? {
    guard !key.isEmpty else { return nil }
    let text = " \(key) "
    return category(
      keywords.first { text.contains(Self.needle($0.key)) }?.categoryId)
  }

  /// Слово словаря для поиска в тексте с пробелами по краям.
  static func needle(_ word: String) -> String {
    word.hasSuffix("*") ? " \(word.dropLast())" : " \(word) "
  }
}

/// Цвета стиля Aqsha для светлой и тёмной темы (ARGB, как в Dart).
struct SkinPalette: Codable {
  struct Colors: Codable {
    let surface: Int
    let ink: Int
    let muted: Int
    let accent: Int
    let accentContainer: Int
    let onAccentContainer: Int
  }
  let light: Colors
  let dark: Colors
}

/// Файлы обмена со Flutter в Library/Application Support.
enum CaptureStore {
  private static var baseURL: URL {
    FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
  }

  static func loadSnapshot() -> CaptureSnapshot? {
    let url = baseURL.appendingPathComponent("capture_snapshot.json")
    guard let data = try? Data(contentsOf: url) else { return nil }
    return try? JSONDecoder().decode(CaptureSnapshot.self, from: data)
  }

  /// Пишет (или перезаписывает) файл оплаты. Имя стабильно для одного id,
  /// поэтому выбор категории заменяет ещё не забранный Flutter файл.
  static func write(_ record: InboxRecord) throws {
    let dir = baseURL.appendingPathComponent("capture_inbox", isDirectory: true)
    try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    let name = "\(fileStamp(for: record.id))-\(record.id).json"
    let data = try JSONEncoder().encode(record)
    try data.write(to: dir.appendingPathComponent(name), options: .atomic)
  }

  /// Время первой записи id — чтобы повторная запись попала в тот же файл.
  private static func fileStamp(for id: String) -> Int {
    let key = "capture.stamp.\(id)"
    let defaults = UserDefaults.standard
    if let stamp = defaults.object(forKey: key) as? Int { return stamp }
    let stamp = Int(Date().timeIntervalSince1970 * 1000)
    defaults.set(stamp, forKey: key)
    return stamp
  }

  static func nowISO() -> String {
    ISO8601DateFormatter().string(from: Date())
  }

  /// Последняя ошибка окошка — для разбора на телефоне (`capture_last_error.txt`).
  static func logError(_ place: String, _ error: Error) {
    let line = "\(nowISO()) \(place): \(error)\n"
    let url = baseURL.appendingPathComponent("capture_last_error.txt")
    try? line.write(to: url, atomically: true, encoding: .utf8)
  }
}

extension Optional where Wrapped == String {
  /// Строка без пробелов по краям; пустая → nil.
  var nonBlank: String? {
    guard let trimmed = self?.trimmingCharacters(in: .whitespacesAndNewlines),
          !trimmed.isEmpty else { return nil }
    return trimmed
  }
}

/// Ключ продавца — то же правило, что в Dart (`MerchantKey.normalize`).
enum MerchantKey {
  static func normalize(_ text: String?) -> String {
    guard let text else { return "" }
    let mapped = text.lowercased().unicodeScalars.map { scalar -> Character in
      CharacterSet.alphanumerics.contains(scalar) ? Character(scalar) : " "
    }
    return String(mapped).split(separator: " ").joined(separator: " ")
  }
}
