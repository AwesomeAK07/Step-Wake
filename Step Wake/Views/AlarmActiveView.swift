//
//  AlarmActiveView.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import SwiftUI
import Combine

struct AlarmActiveView: View {
    @ObservedObject var healthKitManager: HealthKitManager
    @ObservedObject var progressManager: ProgressManager
    @ObservedObject var alarmManager: AlarmManager
    @State private var showingSuccess = false
    @State private var showingFailure = false
    
    private var progress: Double {
        guard let alarm = alarmManager.activeAlarm else { return 0 }
        return min(Double(healthKitManager.currentSteps) / Double(alarm.stepGoal), 1.0)
    }
    
    private var timeRemainingFormatted: String {
        let minutes = Int(alarmManager.timeRemaining) / 60
        let seconds = Int(alarmManager.timeRemaining) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    var body: some View {
        ZStack {
            // Premium background gradient
            AppColors.primaryGradient
                .ignoresSafeArea()
            
            // Animated background elements
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .fill(Color.white.opacity(0.1))
                    .frame(width: 100 + CGFloat(index * 50))
                    .offset(
                        x: CGFloat.random(in: -100...100),
                        y: CGFloat.random(in: -100...100)
                    )
                    .animation(
                        .easeInOut(duration: 3 + Double(index))
                        .repeatForever(autoreverses: true),
                        value: UUID()
                    )
            }
            
            ScrollView {
                VStack(spacing: AppSpacing.xxl) {
                    // Header Section
                    VStack(spacing: AppSpacing.md) {
                        Text("WAKE UP!")
                            .font(AppTypography.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .shadow(color: AppShadows.large, radius: 4, x: 0, y: 2)
                        
                        if let alarm = alarmManager.activeAlarm {
                            Text("Complete \(alarm.stepGoal) steps to dismiss")
                                .font(AppTypography.headline)
                                .foregroundColor(.white.opacity(0.9))
                                .multilineTextAlignment(.center)
                        }
                    }
                    .padding(.top, AppSpacing.xl)
                    
                    // Time Remaining Card
                    PremiumCard {
                        VStack(spacing: AppSpacing.md) {
                            Text("Time Remaining")
                                .font(AppTypography.subheadline)
                                .foregroundColor(AppColors.textSecondary)
                            
                            Text(timeRemainingFormatted)
                                .font(.system(size: 48, weight: .bold, design: .monospaced))
                                .foregroundColor(AppColors.primary)
                                .shadow(color: AppShadows.small, radius: 2, x: 0, y: 1)
                        }
                    }
                    
                    // Progress Ring Section
                    VStack(spacing: AppSpacing.lg) {
                        ZStack {
                            PremiumProgressRing(
                                progress: progress,
                                lineWidth: 16,
                                size: 240,
                                colors: [AppColors.success, AppColors.accent]
                            )
                            
                            VStack(spacing: AppSpacing.sm) {
                                Text("\(healthKitManager.currentSteps)")
                                    .font(.system(size: 42, weight: .bold, design: .rounded))
                                    .foregroundColor(AppColors.textPrimary)
                                
                                if let alarm = alarmManager.activeAlarm {
                                    Text("/ \(alarm.stepGoal)")
                                        .font(AppTypography.title3)
                                        .foregroundColor(AppColors.textSecondary)
                                }
                                
                                Text("STEPS")
                                    .font(AppTypography.caption1)
                                    .fontWeight(.semibold)
                                    .foregroundColor(AppColors.textTertiary)
                                    .tracking(2)
                            }
                        }
                        
                        // Motion Indicator
                        HStack(spacing: AppSpacing.sm) {
                            Circle()
                                .fill(healthKitManager.isMotionDetected ? AppColors.success : AppColors.error)
                                .frame(width: 16, height: 16)
                                .scaleEffect(healthKitManager.isMotionDetected ? 1.3 : 1.0)
                                .animation(.easeInOut(duration: 0.3), value: healthKitManager.isMotionDetected)
                            
                            Text(healthKitManager.isMotionDetected ? "Motion Detected" : "No Motion")
                                .font(AppTypography.subheadline)
                                .foregroundColor(AppColors.textSecondary)
                        }
                        .padding(.horizontal, AppSpacing.lg)
                        .padding(.vertical, AppSpacing.sm)
                        .background(
                            Capsule()
                                .fill(AppColors.surface.opacity(0.8))
                                .shadow(color: AppShadows.small, radius: 4, x: 0, y: 2)
                        )
                    }
                    
                    // Action Buttons
                    VStack(spacing: AppSpacing.md) {
                        if let alarm = alarmManager.activeAlarm, alarm.snoozeEnabled {
                            Button(action: {
                                alarmManager.snoozeAlarm()
                            }) {
                                HStack(spacing: AppSpacing.sm) {
                                    Image(systemName: "clock.arrow.circlepath")
                                    Text("Snooze")
                                }
                            }
                            .buttonStyle(SecondaryButtonStyle())
                        }
                        
                        Button(action: {
                            if healthKitManager.validateStepCompletion(goal: alarmManager.activeAlarm?.stepGoal ?? 0) {
                                progressManager.completeAlarmSession()
                                alarmManager.dismissAlarm()
                                showingSuccess = true
                            } else {
                                showingFailure = true
                            }
                        }) {
                            HStack(spacing: AppSpacing.sm) {
                                Image(systemName: "checkmark.circle.fill")
                                Text("Complete")
                            }
                        }
                        .buttonStyle(PrimaryButtonStyle(isEnabled: progress >= 1.0))
                        .disabled(progress < 1.0)
                    }
                    .padding(.bottom, AppSpacing.xl)
                }
                .padding(.horizontal, AppSpacing.lg)
            }
        }
        .onAppear {
            healthKitManager.startStepTracking()
            if let alarm = alarmManager.activeAlarm {
                progressManager.startAlarmSession(alarm: alarm)
            }
        }
        .onDisappear {
            healthKitManager.stopStepTracking()
        }
        .onChange(of: healthKitManager.currentSteps) { newValue in
            progressManager.updateSessionSteps(newValue)
        }
        .alert("Success!", isPresented: $showingSuccess) {
            Button("OK") { }
        } message: {
            Text("Great job! You've successfully completed your wake-up challenge!")
        }
        .alert("Not Enough Steps", isPresented: $showingFailure) {
            Button("Try Again") { }
        } message: {
            Text("You need to complete the required number of steps to dismiss the alarm. Keep walking!")
        }
    }
}

