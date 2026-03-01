//
//  Badge.swift
//  pmaps
//

import SwiftUI

struct Badge: View {
    let icon: String
    let title: String
    let isUnlocked: Bool

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                Circle()
                    .fill(isUnlocked ? Theme.accentSecondary.opacity(0.15) : Theme.border.opacity(0.5))
                    .frame(width: 56, height: 56)

                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(isUnlocked ? Theme.accentSecondary : Theme.textSecondary.opacity(0.5))
            }

            Text(title)
                .font(Theme.captionFont)
                .foregroundColor(isUnlocked ? Theme.textPrimary : Theme.textSecondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(width: 72)
        .grayscale(isUnlocked ? 0 : 0.8)
    }
}

#Preview("Badge") {
    HStack(spacing: Theme.spacingMedium) {
        Badge(icon: "flame.fill", title: "5-Day Streak", isUnlocked: true)
        Badge(icon: "star.fill", title: "Explorer", isUnlocked: true)
        Badge(icon: "trophy.fill", title: "Champion", isUnlocked: false)
        Badge(icon: "bolt.fill", title: "Speed Run", isUnlocked: false)
    }
    .padding()
    .background(Theme.background)
}
