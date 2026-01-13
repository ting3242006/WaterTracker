//
//  ContentView.swift
//  WaterTracker
//
//  Created by Yi Ting Sung on 2026/1/5.
//

import SwiftUI
import WidgetKit

struct ContentView: View {
    @State private var waterStore = WaterStore.shared

    var body: some View {
        VStack(spacing: 30) {
            // 標題
            VStack(spacing: 8) {
                Image(systemName: "drop.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.blue)
                Text("Water Tracker")
                    .font(.largeTitle)
                    .fontWeight(.bold)
            }
            .padding(.top, 40)

            // 今日喝水量顯示
            VStack(spacing: 12) {
                Text("Today's Intake")
                    .font(.headline)
                    .foregroundStyle(.secondary)

                Text(waterStore.formattedIntake())
                    .font(.system(size: 48, weight: .bold))
                    .foregroundStyle(.blue)

                Text("\(String(format: "%.0f", waterStore.getTodayIntake())) ml")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.blue.opacity(0.1))
            )
            .padding(.horizontal)

            // 快速記錄按鈕
            VStack(spacing: 16) {
                Text("Quick Log")
                    .font(.headline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 16) {
                    QuickLogButton(amount: 250, waterStore: waterStore)
                    QuickLogButton(amount: 500, waterStore: waterStore)
                }

                HStack(spacing: 16) {
                    QuickLogButton(amount: 750, waterStore: waterStore)
                    QuickLogButton(amount: 1000, waterStore: waterStore)
                }
            }
            .padding(.horizontal)

            Spacer()

            // 提示文字
            Text("You can also use Siri or Shortcuts to log water")
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding()
        }
    }
}

struct QuickLogButton: View {
    let amount: Double
    let waterStore: WaterStore

    var body: some View {
        Button(action: {
            waterStore.logWater(milliliters: amount)
            // 立即更新 Widget
            WidgetCenter.shared.reloadAllTimelines()
        }) {
            VStack(spacing: 8) {
                Image(systemName: "plus.circle.fill")
                    .font(.title)
                Text("\(Int(amount)) ml")
                    .font(.headline)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.blue)
            )
            .foregroundStyle(.white)
        }
    }
}

#Preview {
    ContentView()
}
