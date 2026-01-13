//
//  LogWaterIntent.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import AppIntents
// 記錄喝水
struct LogWaterIntent: AppIntent {
    static var title: LocalizedStringResource = "Log Water"
    static var description = IntentDescription("Logs water intake in milliliters.")
    // 接收參數
    @Parameter(title: "Amount (ml)")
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
            amount = try await $milliliters.requestValue("How much water did you drink? (in ml)")
        }

        // 記錄到 WaterStore
        let store = WaterStore.shared
        store.logWater(milliliters: amount)

        // 格式化回應
        let formattedAmount = store.formattedIntake()

        return .result(
            dialog: "Logged \(String(format: "%.0f ml", amount)) of water. Today's total: \(formattedAmount)"
        )
    }

    static var parameterSummary: some ParameterSummary {
        Summary("Log \(\.$milliliters) ml of water")
    }
}
