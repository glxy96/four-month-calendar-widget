import Foundation

struct CalendarHelper {
    private let calendar = Calendar.current

    /// 指定した月の日数を取得
    func numberOfDays(in date: Date) -> Int {
        calendar.range(of: .day, in: .month, for: date)?.count ?? 0
    }

    /// 指定した月の1日が何曜日か（0 = 日曜日）
    func firstWeekdayOfMonth(for date: Date) -> Int {
        let components = calendar.dateComponents([.year, .month], from: date)
        let firstOfMonth = calendar.date(from: components)!
        return calendar.component(.weekday, from: firstOfMonth) - 1
    }

    /// 前月を取得
    func previousMonth(from date: Date) -> Date {
        calendar.date(byAdding: .month, value: -1, to: date)!
    }

    /// 翌月を取得
    func nextMonth(from date: Date) -> Date {
        calendar.date(byAdding: .month, value: 1, to: date)!
    }

    /// 月のタイトル（例: "2026年2月"）
    func monthTitle(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "yyyy年M月"
        return formatter.string(from: date)
    }

    /// 今日かどうか判定
    func isToday(_ day: Int, in monthDate: Date) -> Bool {
        let today = Date()
        let todayComponents = calendar.dateComponents([.year, .month, .day], from: today)
        let monthComponents = calendar.dateComponents([.year, .month], from: monthDate)

        return todayComponents.year == monthComponents.year &&
               todayComponents.month == monthComponents.month &&
               todayComponents.day == day
    }

    /// 指定した日付が日曜日かどうか
    func isSunday(_ day: Int, in monthDate: Date) -> Bool {
        let components = calendar.dateComponents([.year, .month], from: monthDate)
        var dayComponents = components
        dayComponents.day = day

        if let date = calendar.date(from: dayComponents) {
            let weekday = calendar.component(.weekday, from: date)
            return weekday == 1 // 日曜=1
        }
        return false
    }

    /// 指定した日付が土曜日かどうか
    func isSaturday(_ day: Int, in monthDate: Date) -> Bool {
        let components = calendar.dateComponents([.year, .month], from: monthDate)
        var dayComponents = components
        dayComponents.day = day

        if let date = calendar.date(from: dayComponents) {
            let weekday = calendar.component(.weekday, from: date)
            return weekday == 7 // 土曜=7
        }
        return false
    }

    /// 曜日の短縮名（日本語）
    static let weekdaySymbols = ["日", "月", "火", "水", "木", "金", "土"]
}
