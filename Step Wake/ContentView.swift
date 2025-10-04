//
//  ContentView.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import SwiftUI
import Combine

struct ContentView: View {
    @StateObject private var alarmManager = AlarmManager()
    @StateObject private var healthKitManager = HealthKitManager()
    @StateObject private var progressManager = ProgressManager()
    @State private var showingOnboarding = false
    
    var body: some View {
        Group {
            if alarmManager.isAlarmActive {
                AlarmActiveView(
                    healthKitManager: healthKitManager,
                    progressManager: progressManager,
                    alarmManager: alarmManager
                )
            } else {
                MainTabView(
                    alarmManager: alarmManager,
                    healthKitManager: healthKitManager,
                    progressManager: progressManager
                )
            }
        }
        .background(AppColors.backgroundGradient)
        .onAppear {
            checkOnboardingStatus()
        }
        .sheet(isPresented: $showingOnboarding) {
            OnboardingView(
                healthKitManager: healthKitManager,
                onComplete: {
                    showingOnboarding = false
                }
            )
        }
    }
    
    private func checkOnboardingStatus() {
        let hasCompletedOnboarding = UserDefaults.standard.bool(forKey: "HasCompletedOnboarding")
        if !hasCompletedOnboarding {
            showingOnboarding = true
        }
    }
}

struct MainTabView: View {
    @ObservedObject var alarmManager: AlarmManager
    @ObservedObject var healthKitManager: HealthKitManager
    @ObservedObject var progressManager: ProgressManager
    @State private var selectedTab = 0
    
    private let tabs = [
        PremiumTabBar.TabItem(title: "Alarms", icon: "alarm", selectedIcon: "alarm.fill"),
        PremiumTabBar.TabItem(title: "Progress", icon: "chart.bar", selectedIcon: "chart.bar.fill"),
        PremiumTabBar.TabItem(title: "Settings", icon: "gear", selectedIcon: "gear.fill")
    ]
    
    var body: some View {
        ZStack {
            AppColors.backgroundGradient
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Main Content
                TabView(selection: $selectedTab) {
                    AlarmListView(alarmManager: alarmManager)
                        .tag(0)
                    
                    ProgressDashboardView(progressManager: progressManager)
                        .tag(1)
                    
                    SettingsView(
                        healthKitManager: healthKitManager,
                        progressManager: progressManager
                    )
                    .tag(2)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut(duration: 0.3), value: selectedTab)
                
                // Custom Tab Bar
                PremiumTabBar(selectedTab: $selectedTab, tabs: tabs)
            }
        }
    }
}

#Preview {
    ContentView()
}
