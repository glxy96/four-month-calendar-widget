import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "calendar")
                .font(.system(size: 64))
                .foregroundColor(.accentColor)

            Text("4ヶ月カレンダー")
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
                Label("Large: 2×2グリッド（コンパクト）", systemImage: "square.grid.2x2")
                Label("Extra Large: 2×2グリッド（大きめ）", systemImage: "square.grid.2x2")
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
