//
//  WaterStore.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import Foundation
import Observation

@Observable
class WaterStore {
    static let shared = WaterStore()

    // 使用 App Group 讓 App 和 Widget 共享資
    private static let appGroupIdentifier = "group.com.yitingsung.WaterTracker"
    private let userDefaults: UserDefaults

    private let amountKey = "waterAmountIngested" // 今日喝水量
    private let lastResetDateKey = "lastResetDate" // 最後重置日期

    private(set) var amountIngested: Double = 0.0 // 單位：毫升 (ml)
    private var lastResetDate: Date = Date()

    private init() {
        // 使用 App Group 的 UserDefaults
        if let sharedDefaults = UserDefaults(suiteName: WaterStore.appGroupIdentifier) {
            self.userDefaults = sharedDefaults
        } else {
            self.userDefaults = .standard
        }

        // 載入儲存的資料
        loadData()
        checkAndResetDaily()
    }

    /// 載入儲存的資料
    private func loadData() {
        amountIngested = userDefaults.double(forKey: amountKey)
        if let savedDate = userDefaults.object(forKey: lastResetDateKey) as? Date {
            lastResetDate = savedDate
        }
    }

    /// 儲存資料
    private func saveData() {
        userDefaults.set(amountIngested, forKey: amountKey)
        userDefaults.set(lastResetDate, forKey: lastResetDateKey)
    }

    /// 檢查是否需要每日重置（午夜後重新計算）
    private func checkAndResetDaily() {
        let calendar = Calendar.current
        if !calendar.isDateInToday(lastResetDate) {
            amountIngested = 0.0
            lastResetDate = Date()
            saveData()
        }
    }

    /// 記錄喝水量
    /// - Parameter milliliters: 喝水量（毫升）
    func logWater(milliliters: Double) {
        checkAndResetDaily()
        amountIngested += milliliters
        saveData()
    }

    /// 取得今日喝水量（毫升）
    func getTodayIntake() -> Double {
        checkAndResetDaily()
        return amountIngested
    }

    /// 格式化顯示喝水量
    func formattedIntake() -> String {
        let intake = getTodayIntake()
        if intake >= 1000 {
            return String(format: "%.1f L", intake / 1000)
        } else {
            return String(format: "%.0f ml", intake)
        }
    }
}
