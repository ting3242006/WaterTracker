//
//  WaterTrackerWidget.swift
//  WaterTrackerWidget
//
//  Created by Yi Ting Sung on 2026/1/6.
//

import WidgetKit
import SwiftUI
import AppIntents

// MARK: - Timeline Entry
struct WaterEntry: TimelineEntry {
    let date: Date
    let amount: Double

    var formattedAmount: String {
        if amount >= 1000 {
            return String(format: "%.1f L", amount / 1000)
        } else {
            return String(format: "%.0f ml", amount)
        }
    }
}

// MARK: - Timeline Provider
struct WaterTimelineProvider: TimelineProvider {
    // Widget 載入時顯示
    func placeholder(in context: Context) -> WaterEntry {
        WaterEntry(date: Date(), amount: 0)
    }
    // 快速預覽
    func getSnapshot(in context: Context, completion: @escaping (WaterEntry) -> Void) {
        let entry = WaterEntry(date: Date(), amount: getCurrentWaterAmount())
        completion(entry)
    }
    // 建立未來的更新排程
    func getTimeline(in context: Context, completion: @escaping (Timeline<WaterEntry>) -> Void) {
        let currentDate = Date()
        let amount = getCurrentWaterAmount()

        // 建立多個 timeline entries 以確保更新
        var entries: [WaterEntry] = []
        for minuteOffset in 0..<60 {
            let entryDate = Calendar.current.date(byAdding: .minute, value: minuteOffset, to: currentDate)!
            let entry = WaterEntry(date: entryDate, amount: amount)
            entries.append(entry)
        }

        // 使用 .atEnd policy 讓系統在 timeline 結束時立即更新
        let timeline = Timeline(entries: entries, policy: .atEnd)

        completion(timeline)
    }

    private func getCurrentWaterAmount() -> Double {
        guard let userDefaults = UserDefaults(suiteName: "group.com.yitingsung.WaterTracker") else {
            return 0
        }

        let amount = userDefaults.double(forKey: "waterAmountIngested")

        // 檢查是否需要重置（如果不是今天的資料）
        if let lastResetDate = userDefaults.object(forKey: "lastResetDate") as? Date {
            let calendar = Calendar.current
            if !calendar.isDateInToday(lastResetDate) {
                return 0
            }
        }

        return amount
    }
}

// MARK: - Widget View
struct WaterWidgetView: View {
    let entry: WaterEntry
    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .systemSmall:
            SmallWidgetView(entry: entry)
        case .systemMedium:
            MediumWidgetView(entry: entry)
        default:
            SmallWidgetView(entry: entry)
        }
    }
}

// MARK: - Small Widget
struct SmallWidgetView: View {
    let entry: WaterEntry

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(0.3), Color.blue.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 8) {
                Image(systemName: "drop.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(.blue)

                Text(entry.formattedAmount)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.primary)

                Text("今日喝水量")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}

// MARK: - Medium Widget
struct MediumWidgetView: View {
    let entry: WaterEntry

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(0.3), Color.blue.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            HStack(spacing: 20) {
                // 左側：顯示資訊
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "drop.fill")
                            .font(.title)
                            .foregroundStyle(.blue)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("今日喝水量")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text(entry.formattedAmount)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundStyle(.primary)
                        }
                    }

                    // 進度條
                    ProgressView(value: min(entry.amount / 2000, 1.0))
                        .tint(.blue)

                    Text("目標: 2000 ml")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                // 右側：快速記錄按鈕
                VStack(spacing: 12) {
                    Button(intent: QuickLogWaterIntent(amount: 250)) {
                        VStack(spacing: 4) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                            Text("250ml")
                                .font(.caption2)
                        }
                        .frame(width: 70, height: 60)
                        .background(Color.blue.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .buttonStyle(.plain)

                    Button(intent: QuickLogWaterIntent(amount: 500)) {
                        VStack(spacing: 4) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                            Text("500ml")
                                .font(.caption2)
                        }
                        .frame(width: 70, height: 60)
                        .background(Color.blue.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
    }
}

// MARK: - Widget Configuration
struct WaterTrackerWidget: Widget {
    let kind: String = "WaterTrackerWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: WaterTimelineProvider()) { entry in
            if #available(iOS 17.0, *) {
                WaterWidgetView(entry: entry)
                    .containerBackground(.fill.tertiary, for: .widget)
            } else {
                WaterWidgetView(entry: entry)
                    .padding()
                    .background()
            }
        }
        .configurationDisplayName("喝水追蹤")
        .description("追蹤每日喝水量")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Preview
#Preview(as: .systemSmall) {
    WaterTrackerWidget()
} timeline: {
    WaterEntry(date: .now, amount: 500)
    WaterEntry(date: .now, amount: 1500)
}

#Preview(as: .systemMedium) {
    WaterTrackerWidget()
} timeline: {
    WaterEntry(date: .now, amount: 1000)
    WaterEntry(date: .now, amount: 1800)
}
