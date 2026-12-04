import SwiftUI
import WidgetKit

/// Знак «₸» на плашке акцента.
struct AqshaMark: View {
  let palette: WidgetPalette

  var body: some View {
    Text("₸")
      .font(.system(size: 11, weight: .heavy))
      .foregroundColor(Color(argb: palette.onAccent))
      .frame(width: 18, height: 18)
      .background(RoundedRectangle(cornerRadius: 6).fill(Color(argb: palette.accent)))
  }
}

/// Полоса прогресса с необязательной риской темпа.
struct AqshaBar: View {
  let palette: WidgetPalette
  let progress: Double
  var pace: Double = -1
  var over = false
  var height: CGFloat = 5

  var body: some View {
    GeometryReader { geo in
      ZStack(alignment: .leading) {
        Capsule().fill(Color(argb: palette.track))
        Capsule()
          .fill(Color(argb: over ? palette.error : palette.accent))
          .frame(width: max(height, geo.size.width * min(max(progress, 0), 1)))
          .opacity(progress > 0 ? 1 : 0)
        if pace >= 0 {
          Capsule()
            .fill(Color(argb: palette.ink))
            .frame(width: 2, height: height + 6)
            .offset(x: geo.size.width * min(pace, 1) - 1)
        }
      }
    }
    .frame(height: height)
  }
}

/// Малый виджет (E3): «Сегодня», сумма, полоса, «из ≈ N ₸».
struct TodayWidgetView: View {
  let entry: AqshaEntry
  @Environment(\.colorScheme) private var scheme

  var body: some View {
    if let snapshot = entry.snapshot,
       let palette = snapshot.palette(dark: snapshot.isDark(system: scheme)) {
      let today = snapshot.todayShown(on: entry.date)
      VStack(alignment: .leading, spacing: 0) {
        AqshaMark(palette: palette)
        Spacer(minLength: 6)
        Text(today.label)
          .font(.system(size: 11, weight: .semibold))
          .foregroundColor(Color(argb: palette.muted))
        Text(today.value)
          .font(.system(size: 21, weight: .bold, design: .rounded))
          .foregroundColor(Color(argb: palette.ink))
          .minimumScaleFactor(0.6)
          .lineLimit(1)
        if today.progress >= 0 {
          AqshaBar(palette: palette, progress: today.progress, over: today.over)
            .padding(.vertical, 5)
        }
        if !today.footer.isEmpty {
          Text(today.footer)
            .font(.system(size: 10, weight: .semibold))
            .foregroundColor(Color(argb: palette.muted))
            .lineLimit(1)
        }
      }
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
      .aqshaBackground(Color(argb: palette.surface))
    } else {
      OpenAppView()
    }
  }
}

/// Средний виджет (E3): месяц, потрачено / осталось, полоса с риской
/// темпа, «бюджет N ₸» и «≈ N ₸ в день».
struct MonthWidgetView: View {
  let entry: AqshaEntry
  @Environment(\.colorScheme) private var scheme

  var body: some View {
    if let snapshot = entry.snapshot,
       let palette = snapshot.palette(dark: snapshot.isDark(system: scheme)) {
      let month = snapshot.month
      VStack(alignment: .leading, spacing: 7) {
        HStack(spacing: 6) {
          AqshaMark(palette: palette)
          Text(month.title).font(.system(size: 12, weight: .bold))
            .foregroundColor(Color(argb: palette.ink))
          Spacer()
          Text(month.days).font(.system(size: 11, weight: .semibold))
            .foregroundColor(Color(argb: palette.muted))
        }
        HStack(alignment: .top, spacing: 8) {
          figure(month.spentLabel, month.spent, Color(argb: palette.ink), palette)
          if !month.left.isEmpty {
            figure(
              month.leftLabel,
              month.left,
              Color(argb: month.over ? palette.error : palette.accentInk),
              palette
            )
          }
        }
        AqshaBar(
          palette: palette,
          progress: month.progress,
          pace: month.pace,
          over: month.over,
          height: 6
        )
        HStack {
          Text(month.footerLeft)
          Spacer()
          Text(month.footerRight)
        }
        .font(.system(size: 10, weight: .semibold))
        .foregroundColor(Color(argb: palette.muted))
        .lineLimit(1)
      }
      .aqshaBackground(Color(argb: palette.surface))
    } else {
      OpenAppView()
    }
  }

  private func figure(
    _ label: String,
    _ value: String,
    _ color: Color,
    _ palette: WidgetPalette
  ) -> some View {
    VStack(alignment: .leading, spacing: 1) {
      Text(label).font(.system(size: 10.5, weight: .semibold))
        .foregroundColor(Color(argb: palette.muted))
      Text(value).font(.system(size: 17, weight: .bold, design: .rounded))
        .foregroundColor(color)
        .minimumScaleFactor(0.6)
        .lineLimit(1)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
  }
}

/// Снимка ещё нет: приложение не открывали после установки виджета.
struct OpenAppView: View {
  var body: some View {
    VStack(spacing: 6) {
      Text("₸").font(.system(size: 22, weight: .heavy))
      Text("Aqsha").font(.footnote.weight(.semibold))
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .aqshaBackground(Color(.systemBackground))
  }
}

extension View {
  /// Фон виджета: на iOS 17+ — `containerBackground`, раньше — обычный.
  @ViewBuilder
  func aqshaBackground(_ color: Color) -> some View {
    if #available(iOS 17.0, *) {
      containerBackground(color, for: .widget)
    } else {
      padding().background(color)
    }
  }
}
