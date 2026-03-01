//
//  ProgressRing.swift
//  pmaps
//

import SwiftUI

struct ProgressRing: View {
    let progress: Double // 0.0 to 1.0
    var lineWidth: CGFloat = 10
    var size: CGFloat = 80
    var color: Color = Theme.accent

    var body: some View {
        ZStack {
            Circle()
                .stroke(color.opacity(0.15), lineWidth: lineWidth)

            Circle()
                .trim(from: 0, to: CGFloat(min(progress, 1.0)))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: Theme.animationSlow), value: progress)

            Text("\(Int(progress * 100))%")
                .font(Theme.captionFont.weight(.bold))
                .foregroundColor(Theme.textPrimary)
        }
        .frame(width: size, height: size)
    }
}

#Preview("ProgressRing") {
    HStack(spacing: Theme.spacingLarge) {
        ProgressRing(progress: 0.25)
        ProgressRing(progress: 0.65, color: Theme.accentSecondary)
        ProgressRing(progress: 1.0)
    }
    .padding()
    .background(Theme.background)
}
