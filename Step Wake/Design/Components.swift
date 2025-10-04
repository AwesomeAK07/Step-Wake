//
//  Components.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import SwiftUI

// MARK: - Premium Button Styles
struct PrimaryButtonStyle: ButtonStyle {
    var isEnabled: Bool = true
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(AppTypography.headline)
            .foregroundColor(.white)
            .padding(.horizontal, AppSpacing.lg)
            .padding(.vertical, AppSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: AppCornerRadius.lg)
                    .fill(isEnabled ? AppColors.primaryGradient : LinearGradient(colors: [AppColors.textTertiary], startPoint: .top, endPoint: .bottom))
                    .shadow(color: AppShadows.medium, radius: isEnabled ? 8 : 0, x: 0, y: 4)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    var isEnabled: Bool = true
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(AppTypography.headline)
            .foregroundColor(isEnabled ? AppColors.primary : AppColors.textTertiary)
            .padding(.horizontal, AppSpacing.lg)
            .padding(.vertical, AppSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: AppCornerRadius.lg)
                    .fill(AppColors.surface)
                    .overlay(
                        RoundedRectangle(cornerRadius: AppCornerRadius.lg)
                            .stroke(isEnabled ? AppColors.primary : AppColors.textTertiary, lineWidth: 2)
                    )
                    .shadow(color: AppShadows.small, radius: 4, x: 0, y: 2)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct FloatingActionButtonStyle: ButtonStyle {
    var color: Color = AppColors.primary
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.title2)
            .foregroundColor(.white)
            .frame(width: 56, height: 56)
            .background(
                Circle()
                    .fill(LinearGradient(colors: [color, color.opacity(0.8)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .shadow(color: AppShadows.large, radius: 12, x: 0, y: 6)
            )
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

// MARK: - Premium Card Component
struct PremiumCard<Content: View>: View {
    let content: Content
    var padding: CGFloat = AppSpacing.lg
    var cornerRadius: CGFloat = AppCornerRadius.lg
    
    init(padding: CGFloat = AppSpacing.lg, cornerRadius: CGFloat = AppCornerRadius.lg, @ViewBuilder content: () -> Content) {
        self.padding = padding
        self.cornerRadius = cornerRadius
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(AppColors.cardGradient)
                    .shadow(color: AppShadows.medium, radius: 12, x: 0, y: 6)
            )
    }
}

// MARK: - Premium Progress Ring
struct PremiumProgressRing: View {
    let progress: Double
    let lineWidth: CGFloat
    let size: CGFloat
    let colors: [Color]
    
    init(progress: Double, lineWidth: CGFloat = 12, size: CGFloat = 200, colors: [Color] = [AppColors.primary, AppColors.accent]) {
        self.progress = progress
        self.lineWidth = lineWidth
        self.size = size
        self.colors = colors
    }
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(
                    LinearGradient(colors: [AppColors.textTertiary.opacity(0.2)], startPoint: .top, endPoint: .bottom),
                    lineWidth: lineWidth
                )
                .frame(width: size, height: size)
            
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .frame(width: size, height: size)
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.8), value: progress)
        }
    }
}

// MARK: - Premium Stat Card
struct PremiumStatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    let trend: String?
    
    init(title: String, value: String, icon: String, color: Color = AppColors.primary, trend: String? = nil) {
        self.title = title
        self.value = value
        self.icon = icon
        self.color = color
        self.trend = trend
    }
    
    var body: some View {
        PremiumCard {
            VStack(alignment: .leading, spacing: AppSpacing.md) {
                HStack {
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundColor(color)
                        .frame(width: 32, height: 32)
                        .background(
                            Circle()
                                .fill(color.opacity(0.1))
                        )
                    
                    Spacer()
                    
                    if let trend = trend {
                        Text(trend)
                            .font(AppTypography.caption1)
                            .foregroundColor(AppColors.success)
                            .padding(.horizontal, AppSpacing.sm)
                            .padding(.vertical, AppSpacing.xs)
                            .background(
                                Capsule()
                                    .fill(AppColors.success.opacity(0.1))
                            )
                    }
                }
                
                VStack(alignment: .leading, spacing: AppSpacing.xs) {
                    Text(value)
                        .font(AppTypography.title2)
                        .foregroundColor(AppColors.textPrimary)
                        .fontWeight(.bold)
                    
                    Text(title)
                        .font(AppTypography.subheadline)
                        .foregroundColor(AppColors.textSecondary)
                }
            }
        }
    }
}

// MARK: - Premium Section Header
struct PremiumSectionHeader: View {
    let title: String
    let subtitle: String?
    let action: (() -> Void)?
    
    init(title: String, subtitle: String? = nil, action: (() -> Void)? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.action = action
    }
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text(title)
                    .font(AppTypography.title3)
                    .foregroundColor(AppColors.textPrimary)
                    .fontWeight(.bold)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(AppTypography.subheadline)
                        .foregroundColor(AppColors.textSecondary)
                }
            }
            
            Spacer()
            
            if let action = action {
                Button("View All", action: action)
                    .font(AppTypography.callout)
                    .foregroundColor(AppColors.primary)
            }
        }
        .padding(.horizontal, AppSpacing.lg)
        .padding(.vertical, AppSpacing.md)
    }
}

// MARK: - Premium Tab Bar
struct PremiumTabBar: View {
    @Binding var selectedTab: Int
    let tabs: [TabItem]
    
    struct TabItem {
        let title: String
        let icon: String
        let selectedIcon: String?
        
        init(title: String, icon: String, selectedIcon: String? = nil) {
            self.title = title
            self.icon = icon
            self.selectedIcon = selectedIcon
        }
    }
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<tabs.count, id: \.self) { index in
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedTab = index
                    }
                }) {
                    VStack(spacing: AppSpacing.xs) {
                        Image(systemName: selectedTab == index ? (tabs[index].selectedIcon ?? tabs[index].icon) : tabs[index].icon)
                            .font(.title3)
                            .foregroundColor(selectedTab == index ? AppColors.primary : AppColors.textTertiary)
                        
                        Text(tabs[index].title)
                            .font(AppTypography.caption1)
                            .foregroundColor(selectedTab == index ? AppColors.primary : AppColors.textTertiary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, AppSpacing.sm)
                }
            }
        }
        .background(
            RoundedRectangle(cornerRadius: AppCornerRadius.lg)
                .fill(AppColors.surface)
                .shadow(color: AppShadows.medium, radius: 8, x: 0, y: -2)
        )
        .padding(.horizontal, AppSpacing.lg)
        .padding(.bottom, AppSpacing.md)
    }
}
