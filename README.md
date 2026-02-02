# 4ヶ月カレンダーウィジェット

macOS Notification Center用の4ヶ月カレンダーウィジェットです。
先月・当月・翌月・翌々月を2×2グリッドで一目で確認できます。

## 機能

- 4ヶ月分のカレンダーを2×2グリッドで表示
- 今日の日付をハイライト（赤丸）
- 土日を色分け（土曜: 青、日曜: 赤）
- 日本語表示（yyyy年M月形式）
- Largeサイズ（コンパクト）とExtra Largeサイズ（大きめ）対応
- 全月6週固定表示で高さ揃え

## ビルド手順（Mac mini）

### 1. Xcodeで新規プロジェクト作成

1. Xcodeを開く
2. **File > New > Project...** を選択
3. **macOS > App** を選択して **Next**
4. 以下の設定で作成:
   - **Product Name**: `ThreeMonthCalendar`
   - **Team**: (個人のApple ID)
   - **Organization Identifier**: 任意（例: `com.yourname`）
   - **Interface**: `SwiftUI`
   - **Language**: `Swift`
5. 保存先を選んで **Create**

### 2. Widget Extension を追加

1. **File > New > Target...** を選択
2. **macOS > Widget Extension** を選択して **Next**
3. 以下の設定:
   - **Product Name**: `CalendarWidget`
   - **Include Live Activity**: チェックを外す
   - **Include Configuration App Intent**: チェックを外す
4. **Finish** をクリック
5. 「Activate "CalendarWidget" scheme?」と聞かれたら **Activate**

### 3. ソースコードを配置

#### Widget Extension のファイル

自動生成されたファイルを削除し、このリポジトリのファイルで置き換えます。

**CalendarWidget/** フォルダ内:
- `CalendarWidget.swift` を置き換え
- `CalendarWidgetBundle.swift` を置き換え（または内容を修正）
- `Views/` フォルダを作成し、`MonthView.swift` と `CalendarWidgetView.swift` を追加

#### 共有ファイル

**Shared/** フォルダを作成:
1. **File > New > Group** で「Shared」グループを作成
2. `CalendarHelper.swift` を追加

**重要**: `CalendarHelper.swift` は**両方のターゲット**（ThreeMonthCalendar と CalendarWidgetExtension）に追加する必要があります。
- ファイルを選択
- 右側の **File Inspector** で **Target Membership** の両方にチェック

#### ホストアプリのファイル

**ThreeMonthCalendar/** フォルダ内:
- `ThreeMonthCalendarApp.swift` を置き換え
- `ContentView.swift` を置き換え

### 4. ファイル構成（最終形）

```
ThreeMonthCalendar/
├── ThreeMonthCalendar/
│   ├── ThreeMonthCalendarApp.swift
│   └── ContentView.swift
├── CalendarWidget/
│   ├── CalendarWidget.swift
│   ├── CalendarWidgetBundle.swift
│   └── Views/
│       ├── MonthView.swift
│       └── CalendarWidgetView.swift
├── Shared/
│   └── CalendarHelper.swift  ← 両ターゲットに追加
└── ThreeMonthCalendar.xcodeproj
```

### 5. ビルドと実行

1. **Product > Build** (⌘B) でビルド
2. **Product > Run** (⌘R) でアプリを実行
3. Notification Centerを開く（メニューバー右上の日付をクリック）
4. 下にスクロールして **ウィジェットを編集** をクリック
5. 「3ヶ月カレンダー」を追加

### 6. （オプション）アプリをエクスポート

ビルドしたアプリを他のMacで使う場合:

1. **Product > Archive** でアーカイブを作成
2. Archivesウィンドウで **Distribute App** をクリック
3. **Copy App** を選択してエクスポート

または、ビルド後に `~/Library/Developer/Xcode/DerivedData/` から `.app` ファイルを取り出すこともできます。

## トラブルシューティング

### ウィジェットが表示されない

- アプリを一度実行してから、ウィジェットを追加してみてください
- macOSの再起動が必要な場合があります

### ビルドエラー: "CalendarHelper" not found

- `CalendarHelper.swift` が両方のターゲット（ThreeMonthCalendar と CalendarWidgetExtension）に追加されているか確認してください

### Deployment Target エラー

- プロジェクト設定で **Minimum Deployments** を macOS 14.0 以上に設定してください

## カスタマイズ

### 色の変更

`MonthView.swift` 内の以下を編集:
- `weekdayColor(for:)` - 曜日ヘッダーの色
- `DayCell` の `textColor` - 日付の色

### フォントサイズの変更

`MonthView.swift` 内の `.font(.system(size: ...))` の値を調整

## ライセンス

個人使用のため、特にライセンスは設定していません。
