//
//  LogWaterIntent.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import AppIntents
import WidgetKit

struct LogWaterIntent: AppIntent {
    static var title: LocalizedStringResource = "記錄喝水"
    static var description = IntentDescription("記錄喝水量（毫升）")

    @Parameter(title: "水量（毫升）")
    var milliliters: Double?

    init() {}

    init(milliliters: Double) {
        self.milliliters = milliliters
    }

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let amount: Double

        // 如果沒有提供參數，詢問使用者
        if let milliliters = milliliters {
            amount = milliliters
        } else {
            amount = try await $milliliters.requestValue("你喝了多少水？（請輸入毫升數）")
        }

        // 記錄到 WaterStore
        let store = WaterStore.shared
        store.logWater(milliliters: amount)

        // 重新載入所有 Widget
        WidgetCenter.shared.reloadAllTimelines()

        // 格式化回應
        let formattedAmount = store.formattedIntake()

        return .result(
            dialog: "已記錄 \(String(format: "%.0f", amount)) 毫升的水，今天總共喝了 \(formattedAmount)"
        )
    }

    static var parameterSummary: some ParameterSummary {
        Summary("記錄 \(\.$milliliters) 毫升的水")
    }
}
