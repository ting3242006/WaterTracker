//
//  WaterTrackerShortcuts.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import AppIntents
// Siri 語音指令定義
struct WaterTrackerShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: GetWaterIntakeIntent(),
            phrases: [
                "我要在\(.applicationName)看水量",
                "How much water have I had today in \(.applicationName)"
            ],
            shortTitle: "Get Water Intake",
            systemImageName: "drop.fill"
        )

        AppShortcut(
            intent: LogWaterIntent(),
            phrases: [
                "紀錄水量在 \(.applicationName)",
                "I drank water in \(.applicationName)"
            ],
            shortTitle: "Log Water",
            systemImageName: "plus.circle.fill"
        )
    }
}
