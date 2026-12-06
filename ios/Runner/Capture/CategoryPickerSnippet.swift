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
    .animation(.spring(response: 0.35, dampingFraction: 0.85), value: pending.page)
    .animation(.easeOut(duration: 0.2), value: pending.record.note)
    .sensoryFeedback(.success, trigger: pending.chosenId)
    .sensoryFeedback(.selection, trigger: pending.page)
  }

  /// Заголовок — своя заметка или «Оплата Apple Pay»; нажатие на него (✎) —
  /// написать свою. Под ним — магазин и карта.
  private func header(_ pending: PendingPayment) -> some View {
    HStack(alignment: .firstTextBaseline) {
      Button(intent: AddNoteIntent(paymentId: pending.record.id)) {
        VStack(alignment: .leading, spacing: 2) {
          HStack(spacing: 6) {
            Text(pending.record.note.nonBlank ?? pending.title)
              .font(.headline.weight(.bold))
              .lineLimit(1)
              .contentTransition(.opacity)
            Image(systemName: "pencil")
              .font(.caption.weight(.bold))
              .padding(5)
              .background(Circle().fill(colors.primaryContainer))
              .foregroundStyle(colors.onPrimaryContainer)
          }
          if !pending.subtitle.isEmpty {
            Text(pending.subtitle).font(.caption).foregroundStyle(.secondary).lineLimit(1)
          }
        }
        .contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      Spacer(minLength: 8)
      Text(pending.amountText)
        .font(.title2.weight(.bold))
        .monospacedDigit()
        .contentTransition(.numericText())
    }
  }

  private func picker(_ pending: PendingPayment, highlightedId: Int?) -> some View {
    let suggested = snapshot.category(highlightedId)
    let pages = CategoryPages(categories: CaptureFlow.topCategories(
      snapshot, suggested: suggested, limit: snapshot.categories.count))
    let page = pages.clamped(pending.page ?? 0)
    return VStack(alignment: .leading, spacing: 10) {
      HStack {
        Text(text.whereTo).font(.subheadline.weight(.semibold))
        Spacer()
        if page > 0 {
          Text(text.page(page + 1, of: pages.count))
            .font(.caption.weight(.semibold)).monospacedDigit()
            .foregroundStyle(.secondary)
        } else if suggested != nil {
          Label(text.hint, systemImage: "sparkles")
            .font(.caption2.weight(.semibold))
            .padding(.horizontal, 8).padding(.vertical, 3)
            .background(Capsule().fill(colors.primaryContainer))
            .foregroundStyle(colors.onPrimaryContainer)
        }
      }
      grid(pending, pages: pages, page: page, suggested: suggested)
        .id(page)
        .transition(.push(from: .trailing))
    }
  }

  private func grid(
    _ pending: PendingPayment, pages: CategoryPages, page: Int, suggested: CaptureSnapshot.Category?
  ) -> some View {
    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 4), spacing: 10) {
      ForEach(pages.items(page), id: \.id) { category in
        Button(intent: ChooseCategoryIntent(paymentId: pending.record.id, categoryId: category.id)) {
          CategoryChip(name: category.name, symbol: category.symbol,
                       color: AqshaColors.adaptiveColor(light: category.color, dark: category.colorDark ?? category.color),
                       highlighted: category.id == suggested?.id,
                       solid: snapshot.skin == "pop")
        }
        .buttonStyle(.plain)
      }
      if let nav = pages.nav(page) {
        Button(intent: ShowCategoriesPageIntent(paymentId: pending.record.id, page: nav.page)) {
          CategoryChip(name: nav.back ? text.back : text.more,
                       symbol: nav.back ? "arrow.uturn.backward" : "ellipsis",
                       color: .secondary, highlighted: false, solid: false)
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
      if let caption = caption(category, pending) {
        Text(caption)
          .font(.caption).foregroundStyle(.secondary).multilineTextAlignment(.center)
      }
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
  /// Запоминается только место с названием от «Кошелька» — иначе подписи нет.
  private func caption(_ category: CaptureSnapshot.Category, _ pending: PendingPayment) -> String? {
    guard pending.ruleMatched == true else {
      guard pending.record.remember, let place = pending.record.merchant.nonBlank else { return nil }
      return text.remembered(place)
    }
    return pending.record.decidedBy == "user" ? text.onlyThisPayment : text.usually(category.name)
  }
}
