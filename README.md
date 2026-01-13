# Water Tracker Demo App

這是一個參考 [CaffeinePal](https://github.com/superwall/CaffeinePal/tree/app-intents) 實作的喝水量追蹤 App，展示如何使用 **App Intents** 框架整合 Siri 和捷徑功能。

## 專案結構

```
WaterTracker/
├── WaterTracker/
│   ├── WaterTrackerApp.swift      # App 進入點
│   ├── ContentView.swift          # 主介面
│   └── WaterStore.swift           # 資料模型（使用 @Observable）
└── Intents/
    ├── GetWaterIntakeIntent.swift      # 查詢今日喝水量 Intent
    ├── LogWaterIntent.swift            # 記錄喝水 Intent
    └── WaterTrackerShortcuts.swift     # App Shortcuts 設定
```

## 功能特色

### 📱 App 介面
- 顯示今日喝水量總計
- 快速記錄按鈕（250ml, 500ml, 750ml, 1000ml）
- 自動格式化顯示（ml 或 L）
- 每日自動重置

### 🎙️ App Intents 整合

#### 1. GetWaterIntakeIntent（查詢喝水量）
- **功能**：查詢今日已喝水量
- **Siri 語音**：
  - "Check my water intake in WaterTracker"
  - "How much water have I had today in WaterTracker"
- **回傳**：數值 + 語音回饋

#### 2. LogWaterIntent（記錄喝水）
- **功能**：記錄喝水量（毫升）
- **Siri 語音**：
  - "Log water in WaterTracker"
  - "I drank water in WaterTracker"
- **參數**：
  - 可以直接指定毫升數
  - 如果沒提供，會詢問使用者
- **回饋**：確認記錄的水量和今日總計

## 如何使用

### 在 Xcode 中設定

1. **開啟專案**
   ```bash
   open /Users/yitingsung/Developer/WaterTracker/WaterTracker.xcodeproj
   ```

2. **將 Intents 資料夾加入專案**
   - 在 Xcode 中，右鍵點擊專案根目錄
   - 選擇 "Add Files to WaterTracker..."
   - 選擇 `Intents` 資料夾
   - 確認 "Create groups" 和 "Add to targets: WaterTracker" 都有勾選

3. **確認 Info.plist 設定**
   - App Intents 會自動被系統識別，不需要額外設定

4. **編譯並執行**
   - 選擇實體裝置或模擬器
   - 按 Cmd+R 執行

### 使用 Siri

執行 app 後，可以對 Siri 說：

- **查詢喝水量**：
  - "Hey Siri, check my water intake in WaterTracker"

- **記錄喝水**：
  - "Hey Siri, log water in WaterTracker"
  - Siri 會詢問：「How much water did you drink? (in ml)」
  - 回答：「500」

### 使用捷徑 App

1. 開啟「捷徑」App
2. 點擊「+」建立新捷徑
3. 搜尋「WaterTracker」或「Water」
4. 選擇「Get Water Intake」或「Log Water」
5. 設定參數（如果是 Log Water）
6. 加入到捷徑中

## 技術細節

### WaterStore (@Observable)
使用 Swift 的 Observation 框架，提供：
- 共享單例（Singleton）模式
- 自動追蹤狀態變化
- 每日自動重置功能
- 格式化顯示方法

### App Intents 特點
參考 CaffeinePal 的實作模式：
- ✅ 使用 `@Parameter` 定義可選參數
- ✅ 使用 `requestValue` 動態詢問參數
- ✅ 實作 `ReturnsValue` + `ProvidesDialog` 回傳結果
- ✅ 使用 `AppShortcutsProvider` 提供建議的捷徑
- ✅ 支援 Siri 語音觸發

## 與 CaffeinePal 的對應關係

| CaffeinePal | WaterTracker | 說明 |
|-------------|--------------|------|
| CaffeineStore | WaterStore | 資料模型 |
| GetCaffeineIntent | GetWaterIntakeIntent | 查詢 Intent |
| LogEspressoIntent | LogWaterIntent | 記錄 Intent |
| EspressoShot 參數 | milliliters 參數 | Intent 參數 |
| 咖啡因量 (mg) | 喝水量 (ml) | 追蹤單位 |

## 測試建議

1. **基本功能**
   - 點擊快速記錄按鈕，確認數值累加正確
   - 關閉並重新開啟 app，確認資料保留

2. **Siri 整合**
   - 用 Siri 查詢喝水量
   - 用 Siri 記錄喝水（有參數 / 無參數）

3. **捷徑整合**
   - 建立自動化捷徑（例如：早上 8 點提醒喝水）
   - 加入 widget 快速存取

## 延伸功能建議

- [ ] 加入每日目標設定
- [ ] 顯示進度條
- [ ] 加入歷史記錄
- [ ] Widget 擴充功能
- [ ] 自訂快速記錄的水量
- [ ] 推播通知提醒
- [ ] HealthKit 整合

## 參考資源

- [CaffeinePal Repository](https://github.com/superwall/CaffeinePal/tree/app-intents)
- [Apple App Intents Documentation](https://developer.apple.com/documentation/appintents)
- [Swift Observation Framework](https://developer.apple.com/documentation/observation)
