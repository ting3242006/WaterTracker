//
//  WaterTrackerApp.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import SwiftUI
import AppIntents

@main
struct WaterTrackerApp: App {
    init() {
        // 註冊 App Shortcuts 讓 Siri 可以識別
        WaterTrackerShortcuts.updateAppShortcutParameters()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
