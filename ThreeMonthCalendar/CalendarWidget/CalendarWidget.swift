import WidgetKit
import SwiftUI

// MARK: - Timeline Entry
struct CalendarEntry: TimelineEntry {
    let date: Date
}

// MARK: - Timeline Provider
struct CalendarProvider: TimelineProvider {
    func placeholder(in context: Context) -> CalendarEntry {
        CalendarEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (CalendarEntry) -> Void) {
        completion(CalendarEntry(date: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<CalendarEntry>) -> Void) {
        let currentDate = Date()

        // 次の日の0時にタイムラインを更新
        let calendar = Calendar.current
        let tomorrow = calendar.startOfDay(for: calendar.date(byAdding: .day, value: 1, to: currentDate)!)

        let entry = CalendarEntry(date: currentDate)
        let timeline = Timeline(entries: [entry], policy: .after(tomorrow))

        completion(timeline)
    }
}

// MARK: - Widget Definition
struct CalendarWidget: Widget {
    let kind: String = "CalendarWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: CalendarProvider()) { entry in
            CalendarWidgetView(date: entry.date)
        }
        .configurationDisplayName("4ヶ月カレンダー")
        .description("4ヶ月分のカレンダーを一目で確認できます")
        .supportedFamilies([.systemLarge, .systemExtraLarge])
    }
}

// MARK: - Preview
#Preview(as: .systemLarge) {
    CalendarWidget()
} timeline: {
    CalendarEntry(date: Date())
}
