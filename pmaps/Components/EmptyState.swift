//
//  EmptyState.swift
//  pmaps
//

import SwiftUI

struct EmptyState: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    var buttonTitle: String? = nil
    var onAction: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: Theme.spacingMedium) {
            Image(systemName: icon)
                .font(.system(size: 48))
                .foregroundColor(Theme.textSecondary.opacity(0.5))

            Text(title)
                .font(Theme.headlineFont)
                .foregroundColor(Theme.textPrimary)
                .multilineTextAlignment(.center)

            if let subtitle {
                Text(subtitle)
                    .font(Theme.bodyFont)
                    .foregroundColor(Theme.textSecondary)
                    .multilineTextAlignment(.center)
            }

            if let buttonTitle {
                Button(buttonTitle) { onAction?() }
                    .pmapsButtonStyle(.primary)
                    .padding(.top, Theme.spacingSmall)
            }
        }
        .padding(Theme.spacingXL)
        .frame(maxWidth: .infinity)
    }
}

#Preview("EmptyState") {
    VStack {
        EmptyState(
            icon: "map",
            title: "No Walks Yet",
            subtitle: "Take your first walk to start tracking your routes!",
            buttonTitle: "Start Walking"
        )
    }
    .background(Theme.background)
}
