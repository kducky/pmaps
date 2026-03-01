//
//  Card.swift
//  pmaps
//

import SwiftUI

struct Card<Content: View>: View {
    let padding: CGFloat
    @ViewBuilder let content: () -> Content

    init(padding: CGFloat = Theme.spacingMedium, @ViewBuilder content: @escaping () -> Content) {
        self.padding = padding
        self.content = content
    }

    var body: some View {
        content()
            .padding(padding)
            .background(Theme.cardBackground)
            .cornerRadius(Theme.radiusLarge)
            .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: Theme.shadowY)
    }
}

#Preview("Card") {
    VStack(spacing: Theme.spacingMedium) {
        Card {
            VStack(alignment: .leading, spacing: 8) {
                Text("Morning Walk")
                    .font(Theme.headlineFont)
                    .foregroundColor(Theme.textPrimary)
                Text("2.4 km in 35 minutes")
                    .font(Theme.captionFont)
                    .foregroundColor(Theme.textSecondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }

        Card(padding: Theme.spacingLarge) {
            Text("Large padding card")
                .font(Theme.bodyFont)
        }
    }
    .padding()
    .background(Theme.background)
}
