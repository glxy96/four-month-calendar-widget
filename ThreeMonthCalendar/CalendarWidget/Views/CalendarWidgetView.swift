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

    // 4ヶ月レイアウト（Large - 2行×2列）
    private var horizontalLayout: some View {
        VStack(spacing: 3) {
            // 上段: 先月、今月
            HStack(spacing: 3) {
                MonthView(date: helper.previousMonth(from: date), isCompact: true)
                Divider()
                MonthView(date: date, isCompact: true)
            }

            Divider()

            // 下段: 来月、+2月
            HStack(spacing: 3) {
                MonthView(date: helper.nextMonth(from: date), isCompact: true)
                Divider()
                MonthView(date: addMonths(2, to: date), isCompact: true)
            }
        }
        .padding(.horizontal, 4)
        .padding(.vertical, 1)
    }

    // 月を加算するヘルパー
    private func addMonths(_ months: Int, to date: Date) -> Date {
        Calendar.current.date(byAdding: .month, value: months, to: date) ?? date
    }

    // 4ヶ月縦レイアウト（Extra Large - 2列×2行）
    private var verticalLayout: some View {
        HStack(spacing: 6) {
            // 左列: 先月、来月
            VStack(spacing: 2) {
                MonthView(date: helper.previousMonth(from: date), isCompact: false)
                Divider()
                MonthView(date: helper.nextMonth(from: date), isCompact: false)
            }

            Divider()

            // 右列: 今月、+2月
            VStack(spacing: 2) {
                MonthView(date: date, isCompact: false)
                Divider()
                MonthView(date: addMonths(2, to: date), isCompact: false)
            }
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 2)
    }
}

// Preview用にはCalendarWidget.swiftを参照
