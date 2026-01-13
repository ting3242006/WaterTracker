//
//  WaterTrackerShortcuts.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import AppIntents

struct WaterTrackerShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        [
            AppShortcut(
                intent: GetWaterIntakeIntent(),
                phrases: [
                    "在 \(.applicationName) 查看我的喝水量",
                    "在 \(.applicationName) 查詢喝水量",
                    "今天在 \(.applicationName) 喝了多少水",
                    "Check my water intake in \(.applicationName)",
                    "How much water have I had today in \(.applicationName)"
                ],
                shortTitle: "查看喝水量",
                systemImageName: "drop.fill"
            ),
            AppShortcut(
                intent: LogWaterIntent(),
                phrases: [
                    "在 \(.applicationName) 記錄喝水",
                    "用 \(.applicationName) 記錄喝水",
                    "在 \(.applicationName) 我喝水了",
                    "Log water in \(.applicationName)",
                    "I drank water in \(.applicationName)"
                ],
                shortTitle: "記錄喝水",
                systemImageName: "plus.circle.fill"
            )
        ]
    }
}
