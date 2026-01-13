//
//  QuickLogWaterIntent.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import AppIntents
import WidgetKit
// 快速記錄（Widget 按鈕用）
struct QuickLogWaterIntent: AppIntent {
    static var title: LocalizedStringResource = "快速記錄喝水"
    static var description = IntentDescription("快速記錄指定毫升數的水")

    @Parameter(title: "水量（毫升）")
    var amount: Double

    init() {
        self.amount = 250
    }

    init(amount: Double) {
        self.amount = amount
    }

    func perform() async throws -> some IntentResult {
        // 記錄到 WaterStore
        let store = WaterStore.shared
        store.logWater(milliliters: amount)

        // 重新載入所有 Widget
        WidgetCenter.shared.reloadAllTimelines()

        return .result()
    }
}
