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

  private var text: CaptureText { CaptureText(lang: snapshot.lang) }

  var body: some View {
    if let pending {
      VStack(alignment: .leading, spacing: 12) {
        header(pending)
        if let chosen = snapshot.category(pending.chosenId) {
          done(chosen, merchant: pending.title)
            .transition(.scale(scale: 0.94).combined(with: .opacity))
        } else {
          picker(pending)
        }
      }
      .padding(.vertical, 4)
      .animation(.spring(response: 0.35, dampingFraction: 0.8), value: pending.chosenId)
      .sensoryFeedback(.success, trigger: pending.chosenId)
    }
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

  private func picker(_ pending: PendingPayment) -> some View {
    let suggested = snapshot.category(pending.suggestedId)
    let categories = CaptureFlow.topCategories(snapshot, suggested: suggested, limit: 7)
    return VStack(alignment: .leading, spacing: 10) {
      HStack {
        Text(text.whereTo).font(.subheadline.weight(.semibold))
        Spacer()
        if suggested != nil {
          Label(text.hint, systemImage: "sparkles")
            .font(.caption2.weight(.semibold))
            .padding(.horizontal, 8).padding(.vertical, 3)
            .background(Capsule().fill(AqshaColors.primaryContainer))
            .foregroundStyle(AqshaColors.onPrimaryContainer)
        }
      }
      LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 4), spacing: 10) {
        ForEach(categories, id: \.id) { category in
          Button(intent: ChooseCategoryIntent(paymentId: pending.record.id, categoryId: category.id)) {
            CategoryChip(name: category.name, symbol: category.symbol,
                         color: AqshaColors.argb(category.color), highlighted: category.id == suggested?.id)
          }
          .buttonStyle(.plain)
        }
        Button(intent: OpenAqshaIntent()) {
          CategoryChip(name: text.more, symbol: "ellipsis", color: .secondary, highlighted: false)
        }
        .buttonStyle(.plain)
      }
    }
  }

  private func done(_ category: CaptureSnapshot.Category, merchant: String) -> some View {
    VStack(spacing: 6) {
      Image(systemName: "checkmark.circle.fill")
        .font(.system(size: 46, weight: .semibold))
        .foregroundStyle(AqshaColors.primary)
        .symbolEffect(.bounce, value: category.id)
      Text(text.recorded(category.name)).font(.subheadline.weight(.bold))
      Text(text.remembered(merchant))
        .font(.caption).foregroundStyle(.secondary).multilineTextAlignment(.center)
    }
    .frame(maxWidth: .infinity)
    .padding(.vertical, 8)
  }
}

@available(iOS 26.0, *)
private struct CategoryChip: View {
  let name: String
  let symbol: String
  let color: Color
  let highlighted: Bool

  var body: some View {
    VStack(spacing: 5) {
      ZStack {
        Circle().fill(color.opacity(0.18))
        Image(systemName: symbol)
          .font(.system(size: 19, weight: .semibold))
          .foregroundStyle(color)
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

/// Цвета темы Aqsha (ColorScheme.fromSeed(#1B8E5A)) для светлой и тёмной темы.
enum AqshaColors {
  static let primary = adaptive(light: 0x296A47, dark: 0x93D5AB)
  static let primaryContainer = adaptive(light: 0xAEF2C5, dark: 0x085131)
  static let onPrimaryContainer = adaptive(light: 0x002111, dark: 0xAEF2C5)

  static func argb(_ value: Int) -> Color {
    Color(uiColor: uiColor(value & 0xFFFFFF))
  }

  private static func adaptive(light: Int, dark: Int) -> Color {
    Color(uiColor: UIColor { traits in
      uiColor(traits.userInterfaceStyle == .dark ? dark : light)
    })
  }

  private static func uiColor(_ rgb: Int) -> UIColor {
    UIColor(
      red: CGFloat((rgb >> 16) & 0xFF) / 255,
      green: CGFloat((rgb >> 8) & 0xFF) / 255,
      blue: CGFloat(rgb & 0xFF) / 255,
      alpha: 1)
  }
}
