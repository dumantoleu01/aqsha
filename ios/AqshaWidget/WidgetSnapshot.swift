import Foundation
import SwiftUI

/// Где приложение и виджет делят данные. Включается вместе с App Group —
/// см. docs/ios-widget.md (на бесплатном профиле App Group недоступен).
enum AqshaWidgetConfig {
  static let appGroup = "group.kz.aqsha.aqsha"
  /// Ключ снимка — тот же, что у Android (`HomeWidgetSync`).
  static let key = "aqsha_widget"
}

/// Цвета стиля Aqsha для одной темы (ARGB, как в `SkinTokens`).
struct WidgetPalette: Codable {
  let surface: Int
  let ink: Int
  let muted: Int
  let accent: Int
  let accentInk: Int
  let onAccent: Int
  let track: Int
  let error: Int
}

struct WidgetToday: Codable {
  let label: String
  let value: String
  let zero: String
  let footer: String
  let nextFooter: String
  /// Доля полосы 0…1; -1 — полосы нет.
  let progress: Double
  let over: Bool
}

struct WidgetMonth: Codable {
  let title: String
  let days: String
  let spentLabel: String
  let spent: String
  let leftLabel: String
  let left: String
  let over: Bool
  let progress: Double
  /// Риска темпа 0…1; -1 — нет (нет общего бюджета).
  let pace: Double
  let footerLeft: String
  let footerRight: String
}

/// Снимок, который пишет Dart: готовые строки и цвета. Контракт —
/// docs/home-widget.md.
struct WidgetSnapshot: Codable {
  let v: Int
  let lang: String
  /// «Сегодня» снимка, `гггг-мм-дд`.
  let date: String
  let monthKey: String
  /// Тема Aqsha: system / light / dark.
  let theme: String
  let colors: [String: WidgetPalette]
  let today: WidgetToday
  let month: WidgetMonth

  static func load() -> WidgetSnapshot? {
    guard
      let raw = UserDefaults(suiteName: AqshaWidgetConfig.appGroup)?
        .string(forKey: AqshaWidgetConfig.key),
      let data = raw.data(using: .utf8)
    else { return nil }
    return try? JSONDecoder().decode(WidgetSnapshot.self, from: data)
  }

  /// Тёмная ли тема: своя тема Aqsha или, если «system», — телефона.
  func isDark(system scheme: ColorScheme) -> Bool {
    switch theme {
    case "dark": return true
    case "light": return false
    default: return scheme == .dark
    }
  }

  func palette(dark: Bool) -> WidgetPalette? { colors[dark ? "dark" : "light"] }

  /// «Сегодня» на день [day]: снимок не сегодняшний — потрачено 0,
  /// назавтра — с «из ≈ N» на завтра, позже — без него.
  func todayShown(on day: Date) -> WidgetToday {
    if date == Self.dayKey(day) { return today }
    let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: day) ?? day
    let next = date == Self.dayKey(yesterday) ? today.nextFooter : ""
    return WidgetToday(
      label: today.label,
      value: today.zero,
      zero: today.zero,
      footer: next,
      nextFooter: "",
      progress: next.isEmpty ? -1 : 0,
      over: false
    )
  }

  static func dayKey(_ day: Date) -> String {
    let format = DateFormatter()
    format.locale = Locale(identifier: "en_US_POSIX")
    format.dateFormat = "yyyy-MM-dd"
    return format.string(from: day)
  }
}

extension Color {
  /// Цвет из ARGB, как его хранит Flutter (`Color.toARGB32()`).
  init(argb: Int) {
    let value = UInt32(truncatingIfNeeded: argb)
    self.init(
      .sRGB,
      red: Double((value >> 16) & 0xFF) / 255,
      green: Double((value >> 8) & 0xFF) / 255,
      blue: Double(value & 0xFF) / 255,
      opacity: Double((value >> 24) & 0xFF) / 255
    )
  }
}
