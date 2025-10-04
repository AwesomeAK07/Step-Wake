//
//  SettingsView.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject var healthKitManager: HealthKitManager
    @ObservedObject var progressManager: ProgressManager
    @State private var showingResetAlert = false
    @State private var showingAbout = false
    
    var body: some View {
        NavigationView {
            ZStack {
                AppColors.backgroundGradient
                    .ignoresSafeArea()
                
                ScrollView {
                    LazyVStack(spacing: AppSpacing.lg) {
                        // Health & Permissions Section
                        PremiumCard {
                            VStack(spacing: AppSpacing.lg) {
                                PremiumSectionHeader(title: "Health & Permissions", subtitle: "Step tracking access")
                                
                                HStack(spacing: AppSpacing.md) {
                                    ZStack {
                                        Circle()
                                            .fill(healthKitManager.isAuthorized ? AppColors.success.opacity(0.1) : AppColors.error.opacity(0.1))
                                            .frame(width: 50, height: 50)
                                        
                                        Image(systemName: "heart.fill")
                                            .font(.title2)
                                            .foregroundColor(healthKitManager.isAuthorized ? AppColors.success : AppColors.error)
                                    }
                                    
                                    VStack(alignment: .leading, spacing: AppSpacing.xs) {
                                        Text("HealthKit Access")
                                            .font(AppTypography.headline)
                                            .foregroundColor(AppColors.textPrimary)
                                        
                                        Text(healthKitManager.isAuthorized ? "Granted" : "Not Granted")
                                            .font(AppTypography.subheadline)
                                            .foregroundColor(healthKitManager.isAuthorized ? AppColors.success : AppColors.error)
                                    }
                                    
                                    Spacer()
                                }
                                
                                if !healthKitManager.isAuthorized {
                                    Button("Grant Permission") {
                                        Task {
                                            await healthKitManager.requestAuthorization()
                                        }
                                    }
                                    .buttonStyle(PrimaryButtonStyle())
                                }
                            }
                        }
                        
                        // Progress & Data Section
                        PremiumCard {
                            VStack(spacing: AppSpacing.lg) {
                                PremiumSectionHeader(title: "Progress & Data", subtitle: "Your current stats")
                                
                                VStack(spacing: AppSpacing.md) {
                                    PremiumStatRowView(
                                        icon: "chart.bar.fill",
                                        title: "Current Level",
                                        value: "\(progressManager.userProgress.level)",
                                        color: AppColors.primary
                                    )
                                    
                                    PremiumStatRowView(
                                        icon: "flame.fill",
                                        title: "Current Streak",
                                        value: "\(progressManager.userProgress.currentStreak) days",
                                        color: AppColors.warning
                                    )
                                    
                                    PremiumStatRowView(
                                        icon: "alarm.fill",
                                        title: "Alarms Completed",
                                        value: "\(progressManager.userProgress.totalAlarmsCompleted)",
                                        color: AppColors.secondary
                                    )
                                }
                            }
                        }
                        
                        // App Information Section
                        PremiumCard {
                            VStack(spacing: AppSpacing.lg) {
                                PremiumSectionHeader(title: "App Information", subtitle: "About Step Wake")
                                
                                VStack(spacing: AppSpacing.md) {
                                    Button(action: { showingAbout = true }) {
                                        HStack(spacing: AppSpacing.md) {
                                            Image(systemName: "info.circle.fill")
                                                .font(.title3)
                                                .foregroundColor(AppColors.primary)
                                            
                                            Text("About Step Wake")
                                                .font(AppTypography.body)
                                                .foregroundColor(AppColors.textPrimary)
                                            
                                            Spacer()
                                            
                                            Image(systemName: "chevron.right")
                                                .font(.caption)
                                                .foregroundColor(AppColors.textTertiary)
                                        }
                                    }
                                    
                                    HStack(spacing: AppSpacing.md) {
                                        Image(systemName: "gear")
                                            .font(.title3)
                                            .foregroundColor(AppColors.textTertiary)
                                        
                                        Text("Version")
                                            .font(AppTypography.body)
                                            .foregroundColor(AppColors.textPrimary)
                                        
                                        Spacer()
                                        
                                        Text("1.0.0")
                                            .font(AppTypography.body)
                                            .fontWeight(.semibold)
                                            .foregroundColor(AppColors.textSecondary)
                                    }
                                }
                            }
                        }
                        
                        // Danger Zone Section
                        PremiumCard {
                            VStack(spacing: AppSpacing.lg) {
                                PremiumSectionHeader(title: "Danger Zone", subtitle: "Irreversible actions")
                                
                                Button("Reset All Progress") {
                                    showingResetAlert = true
                                }
                                .buttonStyle(SecondaryButtonStyle())
                                .foregroundColor(AppColors.error)
                            }
                        }
                    }
                    .padding(.horizontal, AppSpacing.lg)
                    .padding(.top, AppSpacing.md)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showingAbout) {
                AboutView()
            }
            .alert("Reset All Progress", isPresented: $showingResetAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Reset", role: .destructive) {
                    progressManager.resetProgress()
                }
            } message: {
                Text("This will permanently delete all your progress, achievements, and statistics. This action cannot be undone.")
            }
        }
    }
}

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                AppColors.backgroundGradient
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: AppSpacing.xl) {
                        // App Icon and Title
                        VStack(spacing: AppSpacing.lg) {
                            ZStack {
                                Circle()
                                    .fill(AppColors.primaryGradient)
                                    .frame(width: 120, height: 120)
                                    .shadow(color: AppShadows.large, radius: 12, x: 0, y: 6)
                                
                                Image(systemName: "figure.walk.circle.fill")
                                    .font(.system(size: 60))
                                    .foregroundColor(.white)
                            }
                            
                            VStack(spacing: AppSpacing.sm) {
                                Text("Step Wake")
                                    .font(AppTypography.largeTitle)
                                    .fontWeight(.bold)
                                    .foregroundColor(AppColors.textPrimary)
                                
                                Text("Version 1.0.0")
                                    .font(AppTypography.headline)
                                    .foregroundColor(AppColors.textSecondary)
                            }
                        }
                        
                        // About Section
                        PremiumCard {
                            VStack(spacing: AppSpacing.lg) {
                                PremiumSectionHeader(title: "About Step Wake", subtitle: "Revolutionary wake-up experience")
                                
                                Text("Step Wake is a revolutionary alarm clock app that forces you to physically wake up by walking a verified number of steps. No more oversleeping - you must actually get up and move to dismiss your alarm!")
                                    .font(AppTypography.body)
                                    .foregroundColor(AppColors.textSecondary)
                                    .multilineTextAlignment(.leading)
                            }
                        }
                        
                        // Features Section
                        PremiumCard {
                            VStack(spacing: AppSpacing.lg) {
                                PremiumSectionHeader(title: "Features", subtitle: "What makes us special")
                                
                                VStack(spacing: AppSpacing.md) {
                                    PremiumFeatureRow(icon: "figure.walk", text: "Step-based alarm dismissal", color: AppColors.primary)
                                    PremiumFeatureRow(icon: "gamecontroller.fill", text: "Gamification with levels and achievements", color: AppColors.secondary)
                                    PremiumFeatureRow(icon: "shield.checkered", text: "Anti-cheat motion detection", color: AppColors.warning)
                                    PremiumFeatureRow(icon: "heart.fill", text: "HealthKit integration", color: AppColors.error)
                                    PremiumFeatureRow(icon: "chart.bar.fill", text: "Progress tracking and statistics", color: AppColors.accent)
                                }
                            }
                        }
                        
                        // Footer
                        VStack(spacing: AppSpacing.md) {
                            Text("Created with ❤️ for better mornings")
                                .font(AppTypography.subheadline)
                                .foregroundColor(AppColors.textTertiary)
                            
                            Text("© 2025 Awesome AK. All rights reserved.")
                                .font(AppTypography.caption1)
                                .foregroundColor(AppColors.textTertiary)
                        }
                        .padding(.top, AppSpacing.lg)
                    }
                    .padding(.horizontal, AppSpacing.lg)
                    .padding(.top, AppSpacing.md)
                }
            }
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .font(AppTypography.headline)
                    .foregroundColor(AppColors.primary)
                }
            }
        }
    }
}

struct PremiumFeatureRow: View {
    let icon: String
    let text: String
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
            
            Text(text)
                .font(AppTypography.body)
                .foregroundColor(AppColors.textPrimary)
            
            Spacer()
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)
            Text(text)
                .font(.body)
        }
    }
}

#Preview {
    SettingsView(healthKitManager: HealthKitManager(), progressManager: ProgressManager())
}
