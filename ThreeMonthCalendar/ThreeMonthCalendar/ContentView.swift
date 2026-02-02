import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "calendar")
                .font(.system(size: 64))
                .foregroundColor(.accentColor)

            Text("3ヶ月カレンダー")
                .font(.largeTitle)
                .fontWeight(.bold)

            VStack(spacing: 8) {
                Text("Notification Center にウィジェットを追加してください")
                    .foregroundColor(.secondary)

                Text("メニューバー右上の日付をクリック → 下にスクロール → 「ウィジェットを編集」")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Divider()
                .padding(.vertical)

            VStack(alignment: .leading, spacing: 12) {
                Label("Large: 横3列レイアウト", systemImage: "rectangle.split.3x1")
                Label("Extra Large: 縦3行レイアウト", systemImage: "rectangle.split.1x2")
            }
            .font(.callout)
            .foregroundColor(.secondary)

            Spacer()
        }
        .padding(40)
        .frame(minWidth: 400, minHeight: 300)
    }
}

#Preview {
    ContentView()
}
