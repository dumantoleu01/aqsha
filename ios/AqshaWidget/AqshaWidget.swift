import SwiftUI
import WidgetKit

/// Виджеты Aqsha на рабочем столе iPhone (E3). Файлы лежат вне проекта
/// Xcode: target «AqshaWidget» и App Group добавляются после перехода на
/// платный аккаунт разработчика — см. docs/ios-widget.md.

struct AqshaEntry: TimelineEntry {
  let date: Date
  let snapshot: WidgetSnapshot?
}

/// Снимок из App Group; новая запись — в полночь, чтобы «Сегодня» само
/// обнулилось, даже если приложение не открывали.
struct AqshaProvider: TimelineProvider {
  func placeholder(in context: Context) -> AqshaEntry {
    AqshaEntry(date: Date(), snapshot: nil)
  }

  func getSnapshot(in context: Context, completion: @escaping (AqshaEntry) -> Void) {
    completion(AqshaEntry(date: Date(), snapshot: WidgetSnapshot.load()))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<AqshaEntry>) -> Void) {
    let now = Date()
    let snapshot = WidgetSnapshot.load()
    let midnight = Calendar.current.startOfDay(
      for: Calendar.current.date(byAdding: .day, value: 1, to: now) ?? now
    )
    completion(
      Timeline(
        entries: [
          AqshaEntry(date: now, snapshot: snapshot),
          AqshaEntry(date: midnight, snapshot: snapshot),
        ],
        policy: .after(midnight.addingTimeInterval(60))
      )
    )
  }
}

/// Малый: «Сегодня: потрачено N ₸, из ≈ M ₸». `kind` — имя для
/// `HomeWidget.updateWidget(iOSName:)`.
struct AqshaTodayWidget: Widget {
  let kind = "AqshaTodayWidget"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: AqshaProvider()) { entry in
      TodayWidgetView(entry: entry)
    }
    .configurationDisplayName("Aqsha · Сегодня")
    .description("Сколько потрачено сегодня и сколько можно")
    .supportedFamilies([.systemSmall])
  }
}

/// Средний: «Месяц: потрачено / осталось, ≈ N ₸ в день».
struct AqshaMonthWidget: Widget {
  let kind = "AqshaMonthWidget"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: AqshaProvider()) { entry in
      MonthWidgetView(entry: entry)
    }
    .configurationDisplayName("Aqsha · Месяц")
    .description("Потрачено и осталось за месяц, ≈ в день")
    .supportedFamilies([.systemMedium])
  }
}

@main
struct AqshaWidgets: WidgetBundle {
  var body: some Widget {
    AqshaTodayWidget()
    AqshaMonthWidget()
  }
}
