//
//  ColorScheme.swift
//  Step Wake
//
//  Created by Abhishek Sharma on 04/10/25.
//

import SwiftUI

struct AppColors {
    // Primary Colors
    static let primary = Color(red: 0.2, green: 0.4, blue: 0.9) // Deep Blue
    static let primaryLight = Color(red: 0.4, green: 0.6, blue: 1.0) // Light Blue
    static let primaryDark = Color(red: 0.1, green: 0.2, blue: 0.7) // Dark Blue
    
    // Secondary Colors
    static let secondary = Color(red: 0.8, green: 0.2, blue: 0.8) // Purple
    static let secondaryLight = Color(red: 0.9, green: 0.4, blue: 0.9) // Light Purple
    static let secondaryDark = Color(red: 0.6, green: 0.1, blue: 0.6) // Dark Purple
    
    // Accent Colors
    static let accent = Color(red: 0.0, green: 0.8, blue: 0.6) // Teal
    static let accentLight = Color(red: 0.2, green: 0.9, blue: 0.7) // Light Teal
    static let accentDark = Color(red: 0.0, green: 0.6, blue: 0.4) // Dark Teal
    
    // Success Colors
    static let success = Color(red: 0.2, green: 0.8, blue: 0.3) // Green
    static let successLight = Color(red: 0.4, green: 0.9, blue: 0.5) // Light Green
    static let successDark = Color(red: 0.1, green: 0.6, blue: 0.2) // Dark Green
    
    // Warning Colors
    static let warning = Color(red: 1.0, green: 0.6, blue: 0.0) // Orange
    static let warningLight = Color(red: 1.0, green: 0.7, blue: 0.2) // Light Orange
    static let warningDark = Color(red: 0.8, green: 0.4, blue: 0.0) // Dark Orange
    
    // Error Colors
    static let error = Color(red: 0.9, green: 0.2, blue: 0.2) // Red
    static let errorLight = Color(red: 1.0, green: 0.4, blue: 0.4) // Light Red
    static let errorDark = Color(red: 0.7, green: 0.1, blue: 0.1) // Dark Red
    
    // Neutral Colors
    static let background = Color(red: 0.98, green: 0.98, blue: 0.99) // Off White
    static let surface = Color.white
    static let surfaceSecondary = Color(red: 0.95, green: 0.96, blue: 0.98) // Light Gray
    static let textPrimary = Color(red: 0.1, green: 0.1, blue: 0.1) // Dark Gray
    static let textSecondary = Color(red: 0.4, green: 0.4, blue: 0.4) // Medium Gray
    static let textTertiary = Color(red: 0.6, green: 0.6, blue: 0.6) // Light Gray
    
    // Gradient Colors
    static let primaryGradient = LinearGradient(
        colors: [primary, primaryLight],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let secondaryGradient = LinearGradient(
        colors: [secondary, secondaryLight],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let accentGradient = LinearGradient(
        colors: [accent, accentLight],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let successGradient = LinearGradient(
        colors: [success, successLight],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let backgroundGradient = LinearGradient(
        colors: [background, surfaceSecondary],
        startPoint: .top,
        endPoint: .bottom
    )
    
    static let cardGradient = LinearGradient(
        colors: [surface, surfaceSecondary],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

struct AppShadows {
    static let small = Color.black.opacity(0.1)
    static let medium = Color.black.opacity(0.15)
    static let large = Color.black.opacity(0.2)
    static let xlarge = Color.black.opacity(0.25)
}

struct AppTypography {
    static let largeTitle = Font.system(size: 34, weight: .bold, design: .rounded)
    static let title1 = Font.system(size: 28, weight: .bold, design: .rounded)
    static let title2 = Font.system(size: 22, weight: .semibold, design: .rounded)
    static let title3 = Font.system(size: 20, weight: .semibold, design: .rounded)
    static let headline = Font.system(size: 17, weight: .semibold, design: .rounded)
    static let body = Font.system(size: 17, weight: .regular, design: .default)
    static let callout = Font.system(size: 16, weight: .regular, design: .default)
    static let subheadline = Font.system(size: 15, weight: .regular, design: .default)
    static let footnote = Font.system(size: 13, weight: .regular, design: .default)
    static let caption1 = Font.system(size: 12, weight: .regular, design: .default)
    static let caption2 = Font.system(size: 11, weight: .regular, design: .default)
}

struct AppSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let xxl: CGFloat = 48
}

struct AppCornerRadius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
    static let xxl: CGFloat = 24
}
