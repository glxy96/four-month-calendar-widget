# Xcode セットアップ記録

実施日: 2026-02-02
環境: Mac mini (macOS)

## 1. 前提確認

### Xcodeの有無を確認
```bash
xcode-select -p && xcodebuild -version
```

結果: Command Line Toolsのみインストール済み、Xcode本体は未インストール
```
xcode-select: error: tool 'xcodebuild' requires Xcode, but active developer directory '/Library/Developer/CommandLineTools' is a command line tools instance
```

## 2. Xcodeのインストール

App Store経由ではなく、XcodesApp を使用。理由:
- ダウンロードが高速
- 複数バージョンの管理が容易
- App Store特有の問題（プログレスバーが進まない等）を回避

### Homebrewの確認
```bash
brew --version
```
結果: `Homebrew 5.0.11` インストール済み

### XcodesAppのインストール
```bash
brew install --cask xcodes
```

### Xcodesアプリを開く
```bash
open -a Xcodes
```

### XcodesアプリでXcodeをインストール
1. Apple IDでサインイン
2. Xcode 16.2 (17C52) を選択してInstall
   - 今回は既にインストール済みだった
3. 「アクティブにする」をクリック

## 3. Xcodeの初期設定

### 開発ツールパスの切り替え
```bash
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
```
目的: システムが参照する開発ツールを Command Line Tools から Xcode 本体に変更。これにより `xcodebuild` 等がXcodeのフル機能を使用可能になる。

### ライセンス同意
```bash
sudo xcodebuild -license accept
```
目的: Xcodeのソフトウェア使用許諾契約にコマンドラインから同意。これを行わないとビルド時にエラーになる。

## 4. セットアップ完了確認

```bash
xcode-select -p
```
期待される出力:
```
/Applications/Xcode.app/Contents/Developer
```

```bash
xcodebuild -version
```
期待される出力:
```
Xcode 16.2
Build version 17C52
```

## 5. Xcodeプロジェクト作成とビルド

実施日: 2026-02-02

### プロジェクト作成
1. Xcode 26.2を起動
2. File > New > Project > macOS > App
3. 設定:
   - Product Name: `ThreeMonthCalendar`
   - Organization Identifier: `com.glxy96`
   - Interface: SwiftUI
   - Language: Swift
4. 保存先: `/Users/ginga/repos/calendar-widget-3month/`

### Widget Extension追加
1. File > New > Target > macOS > Widget Extension
2. 設定:
   - Product Name: `CalendarWidget`
   - Include Control: チェックを外す
   - Include Configuration App Intent: チェックを外す
3. "Activate 'CalendarWidgetExtension' scheme?" で Activate

### ソースファイル統合
1. Sharedグループ作成、CalendarHelper.swift追加（両ターゲットに追加）
2. 自動生成ファイルを削除し、リポジトリのファイルで置き換え
3. Views フォルダと中のファイル（CalendarWidgetView.swift, MonthView.swift）を追加

### ビルド設定
- 両ターゲットのMinimum Deployments: macOS 14.6
- Automatically manage signing: 有効

### ビルドと実行
```bash
# Xcodeで
Product > Build (⌘B)  # ビルド成功
Product > Run (⌘R)    # アプリ実行
```

### ウィジェット登録
1. メニューバー右上の日付をクリック
2. Notification Center > ウィジェットを編集
3. "3ヶ月カレンダー" を追加
4. サイズ選択（Large or Extra Large）

**結果**: ウィジェットが正常に表示され、今日の日付が赤丸でハイライトされることを確認。

## 6. UI調整とレイアウト変更

実施日: 2026-02-02

### 問題点と改善
1. **LazyVGrid ID重複エラー**: 3つの月が同じIDを使用していた
   - 解決: 各月に一意のID (`monthID-day-N`) を付与
2. **月タイトル高さ不揃い**: 月によって週数が異なり高さがバラバラ
   - 解決: 全月を6週（42マス）固定表示
3. **レイアウト変更**: 3ヶ月 → 4ヶ月表示に変更
   - Large: 2×2グリッド（先月、今月、来月、+2月）
   - Extra Large: 2×2グリッド（非コンパクトモード）
4. **月タイトル形式**: "M月 yyyy" → "yyyy年M月" に変更
5. **Extra Large見切れ**: タイトルが上部で見切れる問題
   - 解決: スペーシングとパディングを最適化

### 最終フォント・スペーシング設定
**コンパクトモード (Large)**:
- 月タイトル: 12pt、下部padding 6
- 曜日ヘッダー: 9pt
- 日付: 10pt
- セル高さ: 15px
- グリッド間隔: 2px

**非コンパクトモード (Extra Large)**:
- 月タイトル: 13pt、下部padding 4
- 曜日ヘッダー: 10pt
- 日付: 11pt
- セル高さ: 16px
- グリッド間隔: 2px

## 7. コード署名と配布

### Apple ID設定
1. Xcode > Settings > Accounts でApple ID追加
2. 両ターゲットで **Sign to Run Locally** を選択
3. **Automatically manage signing** を有効化

### 配布用アプリ
ビルド後のアプリ: `~/Library/Developer/Xcode/DerivedData/ThreeMonthCalendar-*/Build/Products/Debug/ThreeMonthCalendar.app`

他のMacでの使用:
1. アプリを `/Applications` にコピー
2. 右クリック > 開く で初回実行
3. Notification Center にウィジェット追加

## 備考

- macOS向け開発の場合、Platformsの追加ダウンロードは不要（macOSはXcodeに組み込み済み）
- iOS/watchOS/tvOS向け開発の場合は、XcodesアプリのPlatformsセクションから必要なシミュレータをダウンロード
- 最終的なBundle ID:
  - メインアプリ: `com.glxy96.ThreeMonthCalendar`
  - Widget Extension: `com.glxy96.ThreeMonthCalendar.CalendarWidget`
