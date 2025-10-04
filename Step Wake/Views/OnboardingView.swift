//
//  OnboardingView.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import SwiftUI

struct OnboardingView: View {
    @ObservedObject var healthKitManager: HealthKitManager
    let onComplete: () -> Void
    
    @State private var currentPage = 0
    @State private var showingHealthKitPermission = false
    
    private let pages = [
        OnboardingPage(
            title: "Welcome to Step Wake",
            subtitle: "The alarm that makes you walk to wake up",
            description: "Never oversleep again! Step Wake forces you to physically get up and walk a set number of steps before you can dismiss your alarm.",
            icon: "figure.walk",
            color: .blue
        ),
        OnboardingPage(
            title: "Gamified Wake-Up",
            subtitle: "Turn waking up into a game",
            description: "Earn experience points, unlock achievements, and level up as you build consistent wake-up habits. Track your streaks and compete with yourself!",
            icon: "gamecontroller.fill",
            color: .green
        ),
        OnboardingPage(
            title: "Anti-Cheat Protection",
            subtitle: "No cheating allowed",
            description: "Our advanced motion detection ensures you actually walk the required steps. No shaking your phone or fake steps - only real movement counts!",
            icon: "shield.checkered",
            color: .orange
        ),
        OnboardingPage(
            title: "HealthKit Integration",
            subtitle: "Track your real steps",
            description: "Step Wake uses Apple's HealthKit to accurately track your steps and movement. We need permission to access your step count data.",
            icon: "heart.fill",
            color: .red
        )
    ]
    
    var body: some View {
        ZStack {
            AppColors.backgroundGradient
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Premium Progress Indicator
                HStack(spacing: AppSpacing.sm) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(index <= currentPage ? AppColors.primary : AppColors.textTertiary.opacity(0.3))
                            .frame(width: index == currentPage ? 24 : 8, height: 8)
                            .animation(.easeInOut(duration: 0.3), value: currentPage)
                    }
                }
                .padding(.top, AppSpacing.xl)
                .padding(.horizontal, AppSpacing.lg)
                
                // Page Content
                TabView(selection: $currentPage) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        PremiumOnboardingPageView(page: pages[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                
                // Premium Navigation Buttons
                VStack(spacing: AppSpacing.md) {
                    HStack {
                        if currentPage > 0 {
                            Button("Back") {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    currentPage -= 1
                                }
                            }
                            .buttonStyle(SecondaryButtonStyle())
                        }
                        
                        Spacer()
                        
                        if currentPage < pages.count - 1 {
                            Button("Next") {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    currentPage += 1
                                }
                            }
                            .buttonStyle(PrimaryButtonStyle())
                        } else {
                            Button("Get Started") {
                                requestHealthKitPermission()
                            }
                            .buttonStyle(PrimaryButtonStyle())
                        }
                    }
                    .padding(.horizontal, AppSpacing.lg)
                }
                .padding(.bottom, AppSpacing.xl)
            }
        }
        .alert("HealthKit Permission Required", isPresented: $showingHealthKitPermission) {
            Button("Grant Permission") {
                Task {
                    await healthKitManager.requestAuthorization()
                    completeOnboarding()
                }
            }
            Button("Skip for Now") {
                completeOnboarding()
            }
        } message: {
            Text("Step Wake needs access to your step count data to function properly. You can grant permission later in Settings.")
        }
    }
    
    private func requestHealthKitPermission() {
        showingHealthKitPermission = true
    }
    
    private func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: "HasCompletedOnboarding")
        onComplete()
    }
}

struct OnboardingPage {
    let title: String
    let subtitle: String
    let description: String
    let icon: String
    let color: Color
}

struct PremiumOnboardingPageView: View {
    let page: OnboardingPage
    
    var body: some View {
        ScrollView {
            VStack(spacing: AppSpacing.xxl) {
                Spacer()
                
                // Premium Icon with Background
                ZStack {
                    Circle()
                        .fill(LinearGradient(
                            colors: [page.color.opacity(0.1), page.color.opacity(0.05)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(width: 160, height: 160)
                        .shadow(color: AppShadows.medium, radius: 12, x: 0, y: 6)
                    
                    Image(systemName: page.icon)
                        .font(.system(size: 80, weight: .light))
                        .foregroundColor(page.color)
                }
                
                // Title and Subtitle
                VStack(spacing: AppSpacing.md) {
                    Text(page.title)
                        .font(AppTypography.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(AppColors.textPrimary)
                        .multilineTextAlignment(.center)
                    
                    Text(page.subtitle)
                        .font(AppTypography.title2)
                        .foregroundColor(page.color)
                        .multilineTextAlignment(.center)
                        .fontWeight(.semibold)
                }
                
                // Description Card
                PremiumCard {
                    Text(page.description)
                        .font(AppTypography.body)
                        .foregroundColor(AppColors.textSecondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                }
                
                Spacer()
            }
            .padding(.horizontal, AppSpacing.lg)
            .padding(.top, AppSpacing.xl)
        }
    }
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // Icon
            Image(systemName: page.icon)
                .font(.system(size: 80))
                .foregroundColor(page.color)
            
            // Title and subtitle
            VStack(spacing: 10) {
                Text(page.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                Text(page.subtitle)
                    .font(.title2)
                    .foregroundColor(page.color)
                    .multilineTextAlignment(.center)
            }
            
            // Description
            Text(page.description)
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    OnboardingView(healthKitManager: HealthKitManager()) {
        print("Onboarding completed")
    }
}
