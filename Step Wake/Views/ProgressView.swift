//
//  ProgressView.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import SwiftUI
import Combine

struct ProgressDashboardView: View {
    @ObservedObject var progressManager: ProgressManager
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationView {
            ZStack {
                AppColors.backgroundGradient
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Premium Tab Selector
                    HStack(spacing: 0) {
                        ForEach(0..<3, id: \.self) { index in
                            Button(action: {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    selectedTab = index
                                }
                            }) {
                                VStack(spacing: AppSpacing.xs) {
                                    Text(tabTitles[index])
                                        .font(AppTypography.headline)
                                        .foregroundColor(selectedTab == index ? AppColors.primary : AppColors.textSecondary)
                                    
                                    Rectangle()
                                        .fill(selectedTab == index ? AppColors.primary : Color.clear)
                                        .frame(height: 3)
                                        .cornerRadius(1.5)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, AppSpacing.md)
                            }
                        }
                    }
                    .background(AppColors.surface)
                    .shadow(color: AppShadows.small, radius: 2, x: 0, y: 1)
                    
                    // Content
                    TabView(selection: $selectedTab) {
                        StatsView(progressManager: progressManager)
                            .tag(0)
                        
                        AchievementsView(progressManager: progressManager)
                            .tag(1)
                        
                        WeeklyStatsView(progressManager: progressManager)
                            .tag(2)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                }
            }
            .navigationTitle("Progress")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    private let tabTitles = ["Stats", "Achievements", "Weekly"]
}

struct StatsView: View {
    @ObservedObject var progressManager: ProgressManager
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: AppSpacing.lg) {
                // Level and Experience Card
                PremiumCard {
                    VStack(spacing: AppSpacing.lg) {
                        // Level Display
                        HStack {
                            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                                Text("Level")
                                    .font(AppTypography.subheadline)
                                    .foregroundColor(AppColors.textSecondary)
                                
                                Text("\(progressManager.userProgress.level)")
                                    .font(AppTypography.largeTitle)
                                    .fontWeight(.bold)
                                    .foregroundColor(AppColors.primary)
                            }
                            
                            Spacer()
                            
                            // Level Badge
                            ZStack {
                                Circle()
                                    .fill(AppColors.primaryGradient)
                                    .frame(width: 60, height: 60)
                                
                                Image(systemName: "star.fill")
                                    .font(.title2)
                                    .foregroundColor(.white)
                            }
                        }
                        
                        // Experience Progress
                        let progress = progressManager.getProgressToNextLevel()
                        VStack(spacing: AppSpacing.sm) {
                            HStack {
                                Text("Experience")
                                    .font(AppTypography.subheadline)
                                    .foregroundColor(AppColors.textSecondary)
                                
                                Spacer()
                                
                                Text("\(progress.current) / \(progress.required)")
                                    .font(AppTypography.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(AppColors.textPrimary)
                            }
                            
                            ProgressView(value: Double(progress.current), total: Double(progress.required))
                                .progressViewStyle(LinearProgressViewStyle(tint: AppColors.primary))
                                .scaleEffect(y: 2)
                        }
                    }
                }
                
                // Streak Cards
                HStack(spacing: AppSpacing.md) {
                    PremiumStatCard(
                        title: "Current Streak",
                        value: "\(progressManager.userProgress.currentStreak)",
                        icon: "flame.fill",
                        color: AppColors.warning,
                        trend: progressManager.userProgress.currentStreak > 0 ? "🔥" : nil
                    )
                    
                    PremiumStatCard(
                        title: "Longest Streak",
                        value: "\(progressManager.userProgress.longestStreak)",
                        icon: "crown.fill",
                        color: AppColors.secondary
                    )
                }
                
                // Total Stats Card
                PremiumCard {
                    VStack(spacing: AppSpacing.lg) {
                        PremiumSectionHeader(title: "Total Statistics")
                        
                        VStack(spacing: AppSpacing.md) {
                            PremiumStatRowView(
                                icon: "alarm.fill",
                                title: "Alarms Completed",
                                value: "\(progressManager.userProgress.totalAlarmsCompleted)",
                                color: AppColors.primary
                            )
                            
                            PremiumStatRowView(
                                icon: "figure.walk",
                                title: "Total Steps",
                                value: "\(progressManager.userProgress.totalStepsWalked.formatted())",
                                color: AppColors.accent
                            )
                            
                            if let lastDate = progressManager.userProgress.lastAlarmDate {
                                PremiumStatRowView(
                                    icon: "clock.fill",
                                    title: "Last Alarm",
                                    value: lastDate.formatted(date: .abbreviated, time: .shortened),
                                    color: AppColors.success
                                )
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, AppSpacing.lg)
            .padding(.top, AppSpacing.md)
        }
    }
}

struct PremiumStatRowView: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: AppSpacing.md) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 24, height: 24)
                .background(
                    Circle()
                        .fill(color.opacity(0.1))
                )
            
            Text(title)
                .font(AppTypography.body)
                .foregroundColor(AppColors.textPrimary)
            
            Spacer()
            
            Text(value)
                .font(AppTypography.body)
                .fontWeight(.semibold)
                .foregroundColor(AppColors.textPrimary)
        }
    }
}

struct StatRowView: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)
            
            Text(title)
                .font(.body)
            
            Spacer()
            
            Text(value)
                .font(.body)
                .fontWeight(.semibold)
        }
    }
}

struct AchievementsView: View {
    @ObservedObject var progressManager: ProgressManager
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: AppSpacing.md) {
                ForEach(progressManager.userProgress.achievements) { achievement in
                    PremiumAchievementRowView(achievement: achievement)
                }
            }
            .padding(.horizontal, AppSpacing.lg)
            .padding(.top, AppSpacing.md)
        }
    }
}

struct PremiumAchievementRowView: View {
    let achievement: Achievement
    
    var body: some View {
        PremiumCard {
            HStack(spacing: AppSpacing.md) {
                // Achievement Icon
                ZStack {
                    Circle()
                        .fill(achievement.isUnlocked ? AppColors.successGradient : LinearGradient(colors: [AppColors.textTertiary.opacity(0.3)], startPoint: .top, endPoint: .bottom))
                        .frame(width: 60, height: 60)
                        .shadow(color: AppShadows.small, radius: 4, x: 0, y: 2)
                    
                    Image(systemName: achievement.icon)
                        .font(.title2)
                        .foregroundColor(achievement.isUnlocked ? .white : AppColors.textTertiary)
                }
                
                // Achievement Details
                VStack(alignment: .leading, spacing: AppSpacing.xs) {
                    Text(achievement.title)
                        .font(AppTypography.headline)
                        .foregroundColor(achievement.isUnlocked ? AppColors.textPrimary : AppColors.textSecondary)
                        .fontWeight(.semibold)
                    
                    Text(achievement.description)
                        .font(AppTypography.subheadline)
                        .foregroundColor(AppColors.textSecondary)
                        .lineLimit(2)
                    
                    if achievement.isUnlocked, let date = achievement.unlockedDate {
                        HStack(spacing: AppSpacing.xs) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.caption)
                                .foregroundColor(AppColors.success)
                            
                            Text("Unlocked \(date.formatted(date: .abbreviated, time: .omitted))")
                                .font(AppTypography.caption1)
                                .foregroundColor(AppColors.success)
                        }
                    } else {
                        HStack(spacing: AppSpacing.xs) {
                            Image(systemName: "target")
                                .font(.caption)
                                .foregroundColor(AppColors.warning)
                            
                            Text("Requirement: \(achievement.requirement)")
                                .font(AppTypography.caption1)
                                .foregroundColor(AppColors.warning)
                        }
                    }
                }
                
                Spacer()
                
                // Status Indicator
                if achievement.isUnlocked {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title3)
                        .foregroundColor(AppColors.success)
                }
            }
        }
        .opacity(achievement.isUnlocked ? 1.0 : 0.7)
    }
}

struct AchievementRowView: View {
    let achievement: Achievement
    
    var body: some View {
        HStack(spacing: 15) {
            ZStack {
                Circle()
                    .fill(achievement.isUnlocked ? Color.yellow : Color.gray.opacity(0.3))
                    .frame(width: 50, height: 50)
                
                Image(systemName: achievement.icon)
                    .font(.title2)
                    .foregroundColor(achievement.isUnlocked ? .white : .gray)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(achievement.title)
                    .font(.headline)
                    .foregroundColor(achievement.isUnlocked ? .primary : .secondary)
                
                Text(achievement.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                if achievement.isUnlocked, let date = achievement.unlockedDate {
                    Text("Unlocked \(date.formatted(date: .abbreviated, time: .omitted))")
                        .font(.caption2)
                        .foregroundColor(.green)
                } else {
                    Text("Requirement: \(achievement.requirement)")
                        .font(.caption2)
                        .foregroundColor(.orange)
                }
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .opacity(achievement.isUnlocked ? 1.0 : 0.6)
    }
}

struct WeeklyStatsView: View {
    @ObservedObject var progressManager: ProgressManager
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: AppSpacing.md) {
                if progressManager.userProgress.weeklyStats.isEmpty {
                    // Premium Empty State
                    VStack(spacing: AppSpacing.xl) {
                        Spacer()
                        
                        ZStack {
                            Circle()
                                .fill(AppColors.accent.opacity(0.1))
                                .frame(width: 120, height: 120)
                            
                            Image(systemName: "chart.bar")
                                .font(.system(size: 50, weight: .light))
                                .foregroundColor(AppColors.accent)
                        }
                        
                        VStack(spacing: AppSpacing.md) {
                            Text("No Weekly Data")
                                .font(AppTypography.title2)
                                .fontWeight(.bold)
                                .foregroundColor(AppColors.textPrimary)
                            
                            Text("Complete some alarms to see your weekly progress and insights")
                                .font(AppTypography.body)
                                .foregroundColor(AppColors.textSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, AppSpacing.xl)
                        }
                        
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ForEach(progressManager.userProgress.weeklyStats.reversed(), id: \.weekStart) { week in
                        PremiumWeeklyStatRowView(weekStat: week)
                    }
                }
            }
            .padding(.horizontal, AppSpacing.lg)
            .padding(.top, AppSpacing.md)
        }
    }
}

struct PremiumWeeklyStatRowView: View {
    let weekStat: WeeklyStat
    
    private var weekFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter
    }
    
    var body: some View {
        PremiumCard {
            VStack(spacing: AppSpacing.lg) {
                // Week Header
                HStack {
                    VStack(alignment: .leading, spacing: AppSpacing.xs) {
                        Text("Week of")
                            .font(AppTypography.caption1)
                            .foregroundColor(AppColors.textSecondary)
                        
                        Text(weekFormatter.string(from: weekStat.weekStart))
                            .font(AppTypography.headline)
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.textPrimary)
                    }
                    
                    Spacer()
                    
                    // Week Badge
                    ZStack {
                        Circle()
                            .fill(AppColors.accentGradient)
                            .frame(width: 40, height: 40)
                        
                        Text("\(weekStat.alarmsCompleted)")
                            .font(AppTypography.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                }
                
                // Stats Grid
                HStack(spacing: AppSpacing.lg) {
                    // Alarms Completed
                    VStack(spacing: AppSpacing.xs) {
                        HStack(spacing: AppSpacing.xs) {
                            Image(systemName: "alarm.fill")
                                .font(.caption)
                                .foregroundColor(AppColors.primary)
                            
                            Text("Alarms")
                                .font(AppTypography.caption1)
                                .foregroundColor(AppColors.textSecondary)
                        }
                        
                        Text("\(weekStat.alarmsCompleted)")
                            .font(AppTypography.title3)
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.textPrimary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, AppSpacing.sm)
                    .background(
                        RoundedRectangle(cornerRadius: AppCornerRadius.sm)
                            .fill(AppColors.primary.opacity(0.05))
                    )
                    
                    // Total Steps
                    VStack(spacing: AppSpacing.xs) {
                        HStack(spacing: AppSpacing.xs) {
                            Image(systemName: "figure.walk")
                                .font(.caption)
                                .foregroundColor(AppColors.accent)
                            
                            Text("Steps")
                                .font(AppTypography.caption1)
                                .foregroundColor(AppColors.textSecondary)
                        }
                        
                        Text("\(weekStat.totalSteps.formatted())")
                            .font(AppTypography.title3)
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.textPrimary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, AppSpacing.sm)
                    .background(
                        RoundedRectangle(cornerRadius: AppCornerRadius.sm)
                            .fill(AppColors.accent.opacity(0.05))
                    )
                }
            }
        }
    }
}

struct WeeklyStatRowView: View {
    let weekStat: WeeklyStat
    
    private var weekFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Week of \(weekFormatter.string(from: weekStat.weekStart))")
                    .font(.headline)
                
                Spacer()
            }
            
            HStack(spacing: 20) {
                VStack {
                    Text("\(weekStat.alarmsCompleted)")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("Alarms")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                VStack {
                    Text("\(weekStat.totalSteps.formatted())")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("Steps")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    ProgressDashboardView(progressManager: ProgressManager())
}
