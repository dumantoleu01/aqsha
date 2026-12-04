import AppIntents
import SwiftUI
import UIKit

/// Окошко после оплаты: карточка с категориями (iOS 26, интерактивный snippet).
/// После нажатия ChooseCategoryIntent вызывает reload(), и окошко
/// перерисовывается в состояние «Записано».
@available(iOS 26.0, *)
struct CategoryPickerSnippet: SnippetIntent {
  static let title: LocalizedStringResource = "Выбор категории"
  static let isDiscoverable = false

  @Parameter(title: "Оплата") var paymentId: String

  init() {}

  init(paymentId: String) {
    self.paymentId = paymentId
  }

  func perform() async throws -> some IntentResult & ShowsSnippetView {
    let snapshot = CaptureStore.loadSnapshot() ?? CaptureSnapshot()
    return .result(view: CategoryPickerView(
      pending: PendingPayments.load(paymentId), snapshot: snapshot))
  }
}

@available(iOS 26.0, *)
struct CategoryPickerView: View {
  let pending: PendingPayment?
  let snapshot: CaptureSnapshot

  @Environment(\.colorScheme) private var systemScheme

  private var text: CaptureText { CaptureText(lang: snapshot.lang) }
  private var colors: AqshaColors { AqshaColors(palette: snapshot.palette) }

  /// Тема Aqsha важнее темы iPhone: окошко тёмное, если тёмная Aqsha.
  private var scheme: ColorScheme {
    switch snapshot.theme {
    case "dark": return .dark
    case "light": return .light
    default: return systemScheme
    }
  }

  /// Свой фон: у новых стилей своя поверхность; «Классика» — как раньше,
  /// только если тема Aqsha расходится с темой iPhone.
  private var ownBackground: Bool {
    scheme != systemScheme || (snapshot.palette != nil && snapshot.skin != "classic")
  }

  var body: some View {
    if let pending {
      content(pending)
        .padding(ownBackground ? 12 : 0)
        .background {
          // Свой фон: у стиля своя бумага/поверхность, либо тема Aqsha
          // отличается от темы iPhone (иначе тёмный текст на тёмной подложке).
          if ownBackground {
            RoundedRectangle(cornerRadius: 22, style: .continuous)
              .fill(colors.surface)
          }
        }
        .environment(\.colorScheme, scheme)
    }
  }

  private func content(_ pending: PendingPayment) -> some View {
    let editing = pending.editing == true
    return VStack(alignment: .leading, spacing: 12) {
      header(pending)
      if let chosen = snapshot.category(pending.chosenId), !editing {
        done(chosen, pending)
          .transition(.scale(scale: 0.94).combined(with: .opacity))
      } else {
        picker(pending, highlightedId: editing ? pending.chosenId : pending.suggestedId)
          .transition(.opacity)
      }
    }
    .padding(.vertical, 4)
    .animation(.spring(response: 0.35, dampingFraction: 0.8), value: pending.chosenId)
    .animation(.spring(response: 0.35, dampingFraction: 0.8), value: editing)
    .sensoryFeedback(.success, trigger: pending.chosenId)
  }

  private func header(_ pending: PendingPayment) -> some View {
    HStack(alignment: .firstTextBaseline) {
      VStack(alignment: .leading, spacing: 2) {
        Text(pending.title).font(.headline.weight(.bold)).lineLimit(1)
        if !pending.subtitle.isEmpty {
          Text(pending.subtitle).font(.caption).foregroundStyle(.secondary).lineLimit(1)
        }
      }
      Spacer(minLength: 8)
      Text(pending.amountText)
        .font(.title2.weight(.bold))
        .monospacedDigit()
        .contentTransition(.numericText())
    }
  }

  private func picker(_ pending: PendingPayment, highlightedId: Int?) -> some View {
    let suggested = snapshot.category(highlightedId)
    let categories = CaptureFlow.topCategories(snapshot, suggested: suggested, limit: 7)
    return VStack(alignment: .leading, spacing: 10) {
      HStack {
        Text(text.whereTo).font(.subheadline.weight(.semibold))
        Spacer()
        if suggested != nil {
          Label(text.hint, systemImage: "sparkles")
            .font(.caption2.weight(.semibold))
            .padding(.horizontal, 8).padding(.vertical, 3)
            .background(Capsule().fill(colors.primaryContainer))
            .foregroundStyle(colors.onPrimaryContainer)
        }
      }
      LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 4), spacing: 10) {
        ForEach(categories, id: \.id) { category in
          Button(intent: ChooseCategoryIntent(paymentId: pending.record.id, categoryId: category.id)) {
            CategoryChip(name: category.name, symbol: category.symbol,
                         color: AqshaColors.adaptiveColor(light: category.color, dark: category.colorDark ?? category.color),
                         highlighted: category.id == suggested?.id,
                         solid: snapshot.skin == "pop")
          }
          .buttonStyle(.plain)
        }
        Button(intent: OpenAqshaIntent()) {
          CategoryChip(name: text.more, symbol: "ellipsis", color: .secondary, highlighted: false,
                       solid: false)
        }
        .buttonStyle(.plain)
      }
    }
  }

  private func done(_ category: CaptureSnapshot.Category, _ pending: PendingPayment) -> some View {
    VStack(spacing: 6) {
      Image(systemName: "checkmark.circle.fill")
        .font(.system(size: 46, weight: .semibold))
        .foregroundStyle(colors.primary)
        .symbolEffect(.bounce, value: category.id)
      Text(text.recorded(category.name)).font(.subheadline.weight(.bold))
      Text(caption(category, pending))
        .font(.caption).foregroundStyle(.secondary).multilineTextAlignment(.center)
      Button(intent: EditCategoryIntent(paymentId: pending.record.id)) {
        Label(text.otherCategory, systemImage: "arrow.triangle.2.circlepath")
          .font(.subheadline.weight(.semibold))
          .padding(.horizontal, 16).padding(.vertical, 9)
          .background(Capsule().fill(colors.primaryContainer))
          .foregroundStyle(colors.onPrimaryContainer)
      }
      .buttonStyle(.plain)
      .padding(.top, 4)
    }
    .frame(maxWidth: .infinity)
    .padding(.vertical, 8)
  }

  /// Подпись под «Записано»: правило места, разовая смена или новое правило.
  private func caption(_ category: CaptureSnapshot.Category, _ pending: PendingPayment) -> String {
    guard pending.ruleMatched == true else { return text.remembered(pending.title) }
    return pending.record.decidedBy == "user" ? text.onlyThisPayment : text.usually(category.name)
  }
}

@available(iOS 26.0, *)
private struct CategoryChip: View {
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
