import SwiftUI
import UIKit

/// Категории окошка по страницам: 8 мест; если все не влезают — по 7
/// на странице, а восьмое место — «Ещё» (дальше) или «Назад» (в начало).
struct CategoryPages {
  static let slots = 8

  let categories: [CaptureSnapshot.Category]

  private var perPage: Int {
    categories.count <= Self.slots ? Self.slots : Self.slots - 1
  }

  var count: Int { max(1, (categories.count + perPage - 1) / perPage) }

  func clamped(_ page: Int) -> Int { min(max(page, 0), count - 1) }

  func items(_ page: Int) -> [CaptureSnapshot.Category] {
    let start = page * perPage
    guard start < categories.count else { return [] }
    return Array(categories[start..<min(start + perPage, categories.count)])
  }

  /// Куда ведёт восьмое место; nil — все категории уже на экране.
  func nav(_ page: Int) -> (page: Int, back: Bool)? {
    guard count > 1 else { return nil }
    return page + 1 < count ? (page + 1, false) : (0, true)
  }
}

@available(iOS 26.0, *)
struct CategoryChip: View {
  let name: String
  let symbol: String
  let color: Color
  let highlighted: Bool
  /// Стиль Pop: плитка залита цветом категории, значок белый.
  let solid: Bool

  var body: some View {
    VStack(spacing: 5) {
      ZStack {
        Circle().fill(solid ? color : color.opacity(0.18))
        Image(systemName: symbol)
          .font(.system(size: 19, weight: .semibold))
          .foregroundStyle(solid ? Color.white : color)
      }
      .frame(width: 46, height: 46)
      .overlay {
        if highlighted {
          Circle().strokeBorder(color, lineWidth: 2).padding(-4)
        }
      }
      Text(name)
        .font(.caption2.weight(.semibold))
        .lineLimit(1)
        .minimumScaleFactor(0.75)
    }
    .frame(maxWidth: .infinity)
    .contentShape(Rectangle())
  }
}

/// Цвета окошка: из палитры стиля в снимке, иначе — классическая тема Aqsha.
struct AqshaColors {
  let primary: Color
  let primaryContainer: Color
  let onPrimaryContainer: Color
  let surface: Color

  init(palette: SkinPalette?) {
    guard let palette else {
      primary = Self.adaptive(light: 0xFF296A47, dark: 0xFF93D5AB)
      primaryContainer = Self.adaptive(light: 0xFFAEF2C5, dark: 0xFF085131)
      onPrimaryContainer = Self.adaptive(light: 0xFF002111, dark: 0xFFAEF2C5)
      surface = Self.adaptive(light: 0xFFF6FBF4, dark: 0xFF1B211D)
      return
    }
    primary = Self.adaptive(light: palette.light.accent, dark: palette.dark.accent)
    primaryContainer = Self.adaptive(light: palette.light.accentContainer, dark: palette.dark.accentContainer)
    onPrimaryContainer = Self.adaptive(light: palette.light.onAccentContainer, dark: palette.dark.onAccentContainer)
    surface = Self.adaptive(light: palette.light.surface, dark: palette.dark.surface)
  }

  static func argb(_ value: Int) -> Color {
    Color(uiColor: uiColor(value))
  }

  static func adaptiveColor(light: Int, dark: Int) -> Color {
    adaptive(light: light, dark: dark)
  }

  private static func adaptive(light: Int, dark: Int) -> Color {
    Color(uiColor: UIColor { traits in
      uiColor(traits.userInterfaceStyle == .dark ? dark : light)
    })
  }

  private static func uiColor(_ argb: Int) -> UIColor {
    UIColor(
      red: CGFloat((argb >> 16) & 0xFF) / 255,
      green: CGFloat((argb >> 8) & 0xFF) / 255,
      blue: CGFloat(argb & 0xFF) / 255,
      alpha: 1)
  }
}
