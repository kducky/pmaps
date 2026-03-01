//
//  Theme.swift
//  pmaps
//
//  Created by Karina See on 2/28/26.
//

import SwiftUI

struct Theme {
    // MARK: - Colors
    static let background = Color(red: 1.0, green: 0.98, blue: 0.95)
    static let accent = Color(red: 0.35, green: 0.75, blue: 0.55)
    static let accentSecondary = Color(red: 0.95, green: 0.65, blue: 0.25)
    static let textPrimary = Color(red: 0.15, green: 0.15, blue: 0.2)
    static let textSecondary = Color(red: 0.5, green: 0.5, blue: 0.55)
    static let destructive = Color(red: 0.9, green: 0.3, blue: 0.3)
    static let cardBackground = Color.white
    static let border = Color(red: 0.88, green: 0.88, blue: 0.9)
    static let gold = Color(red: 1.0, green: 0.84, blue: 0.0)
    static let silver = Color(red: 0.75, green: 0.75, blue: 0.78)
    static let bronze = Color(red: 0.8, green: 0.5, blue: 0.2)

    // MARK: - Fonts
    static let logoFont: Font = .system(size: 48, weight: .black, design: .rounded)
    static let titleFont: Font = .system(size: 28, weight: .bold, design: .rounded)
    static let headlineFont: Font = .system(size: 20, weight: .semibold, design: .rounded)
    static let bodyFont: Font = .system(size: 16, weight: .regular, design: .rounded)
    static let captionFont: Font = .system(size: 14, weight: .medium, design: .rounded)
    static let statFont: Font = .system(size: 32, weight: .bold, design: .rounded)

    // MARK: - Spacing
    static let spacingSmall: CGFloat = 8
    static let spacingMedium: CGFloat = 16
    static let spacingLarge: CGFloat = 32
    static let spacingXL: CGFloat = 48

    // MARK: - Corner Radius
    static let radiusSmall: CGFloat = 8
    static let radiusMedium: CGFloat = 12
    static let radiusLarge: CGFloat = 20
    static let radiusFull: CGFloat = 999

    // MARK: - Shadows
    static let shadowColor = Color.black.opacity(0.08)
    static let shadowRadius: CGFloat = 8
    static let shadowY: CGFloat = 4

    static let shadowColorSubtle = Color.black.opacity(0.04)
    static let shadowRadiusSubtle: CGFloat = 4
    static let shadowYSubtle: CGFloat = 2

    // MARK: - Animation
    static let animationQuick: Double = 0.15
    static let animationDefault: Double = 0.25
    static let animationSlow: Double = 0.4
    static let bounceResponse: Double = 0.35
    static let bounceDamping: Double = 0.6
}
