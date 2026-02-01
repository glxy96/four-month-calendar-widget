import SwiftUI
import WidgetKit

struct CalendarWidgetView: View {
    let date: Date

    @Environment(\.widgetFamily) var family

    private let helper = CalendarHelper()

    var body: some View {
        Group {
            switch family {
            case .systemLarge:
                horizontalLayout
            case .systemExtraLarge:
                verticalLayout
            default:
                horizontalLayout
            }
        }
        .containerBackground(.fill.tertiary, for: .widget)
    }

    // 横3列レイアウト（Large）
    private var horizontalLayout: some View {
        HStack(spacing: 4) {
            MonthView(date: helper.previousMonth(from: date), isCompact: true)

            Divider()
                .frame(height: 120)

            MonthView(date: date, isCompact: true)

            Divider()
                .frame(height: 120)

            MonthView(date: helper.nextMonth(from: date), isCompact: true)
        }
        .padding(4)
    }

    // 縦3行レイアウト（Extra Large）
    private var verticalLayout: some View {
        HStack(spacing: 8) {
            VStack(spacing: 8) {
                MonthView(date: helper.previousMonth(from: date), isCompact: false)
                Divider()
                MonthView(date: date, isCompact: false)
                Divider()
                MonthView(date: helper.nextMonth(from: date), isCompact: false)
            }
            .frame(maxWidth: 200)

            Spacer()
        }
        .padding(8)
    }
}

// Preview用にはCalendarWidget.swiftを参照
