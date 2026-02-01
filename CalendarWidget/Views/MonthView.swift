import SwiftUI
import WidgetKit

struct MonthView: View {
    let date: Date
    let isCompact: Bool

    private let helper = CalendarHelper()
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 7)

    var body: some View {
        VStack(alignment: .center, spacing: isCompact ? 2 : 4) {
            // 月タイトル
            Text(helper.monthTitle(for: date))
                .font(.system(size: isCompact ? 10 : 12, weight: .semibold))
                .foregroundColor(.primary)

            // 曜日ヘッダー
            HStack(spacing: 0) {
                ForEach(0..<7, id: \.self) { index in
                    Text(CalendarHelper.weekdaySymbols[index])
                        .font(.system(size: isCompact ? 7 : 9, weight: .medium))
                        .foregroundColor(weekdayColor(for: index))
                        .frame(maxWidth: .infinity)
                }
            }

            // 日付グリッド
            LazyVGrid(columns: columns, spacing: isCompact ? 1 : 2) {
                // 月初までの空白
                ForEach(0..<helper.firstWeekdayOfMonth(for: date), id: \.self) { _ in
                    Text("")
                        .frame(maxWidth: .infinity, minHeight: isCompact ? 12 : 16)
                }

                // 日付
                ForEach(1...helper.numberOfDays(in: date), id: \.self) { day in
                    DayCell(
                        day: day,
                        isToday: helper.isToday(day, in: date),
                        isSunday: helper.isSunday(day, in: date),
                        isSaturday: helper.isSaturday(day, in: date),
                        isCompact: isCompact
                    )
                }
            }
        }
        .padding(isCompact ? 4 : 8)
    }

    private func weekdayColor(for index: Int) -> Color {
        switch index {
        case 0: return .red.opacity(0.8)      // 日曜
        case 6: return .blue.opacity(0.8)     // 土曜
        default: return .secondary
        }
    }
}

struct DayCell: View {
    let day: Int
    let isToday: Bool
    let isSunday: Bool
    let isSaturday: Bool
    let isCompact: Bool

    var body: some View {
        ZStack {
            if isToday {
                Circle()
                    .fill(Color.red)
                    .frame(width: isCompact ? 14 : 18, height: isCompact ? 14 : 18)
            }

            Text("\(day)")
                .font(.system(size: isCompact ? 8 : 10, weight: isToday ? .bold : .regular))
                .foregroundColor(textColor)
        }
        .frame(maxWidth: .infinity, minHeight: isCompact ? 12 : 16)
    }

    private var textColor: Color {
        if isToday {
            return .white
        }
        if isSunday {
            return .red.opacity(0.8)
        }
        if isSaturday {
            return .blue.opacity(0.8)
        }
        return .primary
    }
}

#Preview {
    MonthView(date: Date(), isCompact: false)
        .frame(width: 150, height: 150)
        .background(Color(.windowBackgroundColor))
}
