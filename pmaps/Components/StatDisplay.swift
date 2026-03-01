//
//  StatDisplay.swift
//  pmaps
//

import SwiftUI

struct StatDisplay: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 2) {
            Text(value)
                .font(Theme.statFont)
                .foregroundColor(Theme.textPrimary)
            Text(label)
                .font(Theme.captionFont)
                .foregroundColor(Theme.textSecondary)
        }
    }
}

#Preview("StatDisplay") {
    HStack(spacing: Theme.spacingLarge) {
        StatDisplay(value: "2.4", label: "km")
        StatDisplay(value: "12", label: "walks")
        StatDisplay(value: "35", label: "min")
    }
    .padding()
    .background(Theme.background)
}
