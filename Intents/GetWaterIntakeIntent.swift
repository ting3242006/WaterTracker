//
//  GetWaterIntakeIntent.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import AppIntents

struct GetWaterIntakeIntent: AppIntent {
    static var title: LocalizedStringResource = "查看喝水量"
    static var description = IntentDescription("顯示今天喝了多少水")

    func perform() async throws -> some IntentResult & ReturnsValue<Double> & ProvidesDialog {
        let store = WaterStore.shared
        let intake = store.getTodayIntake()
        let formattedIntake = store.formattedIntake()

        return .result(
            value: intake,
            dialog: "你今天已經喝了 \(formattedIntake) 的水"
        )
    }
}
