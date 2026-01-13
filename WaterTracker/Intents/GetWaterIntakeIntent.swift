//
//  GetWaterIntakeIntent.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import AppIntents
// 查詢喝水量
struct GetWaterIntakeIntent: AppIntent {
    static var title: LocalizedStringResource = "Get Water Intake"
    static var description = IntentDescription("Shows how much water you've had today.")

    // ReturnsValue → 可以讓 Shortcut 拿到數值做後續串接
    // ProvidesDialog → 讓 Siri 有語音/文字回饋
    func perform() async throws -> some IntentResult & ReturnsValue<Double> & ProvidesDialog {
        let store = WaterStore.shared
        let intake = store.getTodayIntake()
        let formattedIntake = store.formattedIntake()

        return .result(
            value: intake,
            dialog: "You've had \(formattedIntake) of water today."
        )
    }
}
