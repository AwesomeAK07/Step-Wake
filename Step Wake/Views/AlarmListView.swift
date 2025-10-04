//
//  AlarmListView.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import SwiftUI

struct AlarmListView: View {
    @ObservedObject var alarmManager: AlarmManager
    @State private var showingAddAlarm = false
    @State private var editingAlarm: Alarm?
    
    var body: some View {
        NavigationView {
            ZStack {
                AppColors.backgroundGradient
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    if alarmManager.alarms.isEmpty {
                        // Premium Empty State
                        VStack(spacing: AppSpacing.xl) {
                            Spacer()
                            
                            ZStack {
                                Circle()
                                    .fill(AppColors.primary.opacity(0.1))
                                    .frame(width: 120, height: 120)
                                
                                Image(systemName: "alarm")
                                    .font(.system(size: 50, weight: .light))
                                    .foregroundColor(AppColors.primary)
                            }
                            
                            VStack(spacing: AppSpacing.md) {
                                Text("No Alarms Set")
                                    .font(AppTypography.title1)
                                    .fontWeight(.bold)
                                    .foregroundColor(AppColors.textPrimary)
                                
                                Text("Create your first step alarm to start your journey towards better mornings")
                                    .font(AppTypography.body)
                                    .foregroundColor(AppColors.textSecondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, AppSpacing.xl)
                            }
                            
                            Button(action: { showingAddAlarm = true }) {
                                HStack(spacing: AppSpacing.sm) {
                                    Image(systemName: "plus.circle.fill")
                                    Text("Create First Alarm")
                                }
                            }
                            .buttonStyle(PrimaryButtonStyle())
                            
                            Spacer()
                        }
                    } else {
                        // Premium Alarms List
                        ScrollView {
                            LazyVStack(spacing: AppSpacing.md) {
                                ForEach(alarmManager.alarms) { alarm in
                                    PremiumAlarmRowView(
                                        alarm: alarm,
                                        onToggle: { alarmManager.toggleAlarm(alarm) },
                                        onEdit: { editingAlarm = alarm }
                                    )
                                }
                            }
                            .padding(.horizontal, AppSpacing.lg)
                            .padding(.top, AppSpacing.md)
                        }
                    }
                }
            }
            .navigationTitle("Alarms")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddAlarm = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(AppColors.primary)
                    }
                }
            }
            .sheet(isPresented: $showingAddAlarm) {
                AddAlarmView(alarmManager: alarmManager)
            }
            .sheet(item: $editingAlarm) { alarm in
                EditAlarmView(alarm: alarm, alarmManager: alarmManager)
            }
        }
    }
    
    private func deleteAlarms(offsets: IndexSet) {
        for index in offsets {
            alarmManager.deleteAlarm(alarmManager.alarms[index])
        }
    }
}

struct PremiumAlarmRowView: View {
    let alarm: Alarm
    let onToggle: () -> Void
    let onEdit: () -> Void
    
    private var timeFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter
    }
    
    var body: some View {
        PremiumCard {
            HStack(spacing: AppSpacing.md) {
                // Time Display
                VStack(alignment: .leading, spacing: AppSpacing.xs) {
                    Text(timeFormatter.string(from: alarm.time))
                        .font(AppTypography.title2)
                        .fontWeight(.bold)
                        .foregroundColor(AppColors.textPrimary)
                    
                    HStack(spacing: AppSpacing.sm) {
                        // Step Goal
                        HStack(spacing: AppSpacing.xs) {
                            Image(systemName: "figure.walk")
                                .font(.caption)
                                .foregroundColor(AppColors.primary)
                            Text("\(alarm.stepGoal)")
                                .font(AppTypography.caption1)
                                .foregroundColor(AppColors.textSecondary)
                        }
                        
                        // Difficulty Badge
                        Text(alarm.difficulty.displayName)
                            .font(AppTypography.caption2)
                            .fontWeight(.semibold)
                            .padding(.horizontal, AppSpacing.sm)
                            .padding(.vertical, AppSpacing.xs)
                            .background(
                                Capsule()
                                    .fill(difficultyColor.opacity(0.15))
                            )
                            .foregroundColor(difficultyColor)
                    }
                }
                
                Spacer()
                
                // Toggle Switch
                Toggle("", isOn: Binding(
                    get: { alarm.isEnabled },
                    set: { _ in onToggle() }
                ))
                .labelsHidden()
                .tint(AppColors.primary)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            onEdit()
        }
    }
    
    private var difficultyColor: Color {
        switch alarm.difficulty {
        case .easy: return AppColors.success
        case .medium: return AppColors.warning
        case .hard: return AppColors.error
        case .extreme: return AppColors.secondary
        }
    }
}

struct AlarmRowView: View {
    let alarm: Alarm
    let onToggle: () -> Void
    let onEdit: () -> Void
    
    private var timeFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter
    }
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(timeFormatter.string(from: alarm.time))
                    .font(.title2)
                    .fontWeight(.semibold)
                
                HStack {
                    Text("\(alarm.stepGoal) steps")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(alarm.difficulty.displayName)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(difficultyColor.opacity(0.2))
                        .foregroundColor(difficultyColor)
                        .cornerRadius(8)
                }
            }
            
            Spacer()
            
            Toggle("", isOn: Binding(
                get: { alarm.isEnabled },
                set: { _ in onToggle() }
            ))
            .labelsHidden()
        }
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .onTapGesture {
            onEdit()
        }
    }
    
    private var difficultyColor: Color {
        switch alarm.difficulty {
        case .easy: return .green
        case .medium: return .orange
        case .hard: return .red
        case .extreme: return .purple
        }
    }
}

#Preview {
    AlarmListView(alarmManager: AlarmManager())
}
