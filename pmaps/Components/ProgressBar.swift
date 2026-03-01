//
//  ProgressBar.swift
//  pmaps
//

import SwiftUI

struct ProgressBar: View {
    let progress: Double // 0.0 to 1.0
    var label: String? = nil
    var valueText: String? = nil
    var color: Color = Theme.accent

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            if label != nil || valueText != nil {
                HStack {
                    if let label {
                        Text(label)
                            .font(Theme.captionFont)
                            .foregroundColor(Theme.textSecondary)
                    }
                    Spacer()
                    if let valueText {
                        Text(valueText)
                            .font(Theme.captionFont.weight(.semibold))
                            .foregroundColor(Theme.textPrimary)
                    }
                }
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(color.opacity(0.15))

                    Capsule()
                        .fill(color)
                        .frame(width: geo.size.width * CGFloat(min(progress, 1.0)))
                        .animation(.easeInOut(duration: Theme.animationDefault), value: progress)
                }
            }
            .frame(height: 10)
        }
    }
}

#Preview("ProgressBar") {
    VStack(spacing: Theme.spacingLarge) {
        ProgressBar(progress: 0.7, label: "Daily Goal", valueText: "70%")
        ProgressBar(progress: 0.4, label: "XP to Next Level", valueText: "400/1000", color: Theme.accentSecondary)
        ProgressBar(progress: 1.0, label: "Complete!")
    }
    .padding()
    .background(Theme.background)
}
