//
//  Avatar.swift
//  pmaps
//

import SwiftUI

struct Avatar: View {
    enum Size {
        case small, medium, large

        var dimension: CGFloat {
            switch self {
            case .small: return 32
            case .medium: return 48
            case .large: return 64
            }
        }

        var iconSize: Font {
            switch self {
            case .small: return .caption
            case .medium: return .title3
            case .large: return .title
            }
        }
    }

    var icon: String = "person.fill"
    var size: Size = .medium
    var borderColor: Color = Theme.accent

    var body: some View {
        ZStack {
            Circle()
                .fill(borderColor.opacity(0.12))

            Image(systemName: icon)
                .font(size.iconSize)
                .foregroundColor(borderColor)
        }
        .frame(width: size.dimension, height: size.dimension)
        .overlay(
            Circle()
                .stroke(borderColor, lineWidth: 2)
        )
    }
}

#Preview("Avatar") {
    HStack(spacing: Theme.spacingMedium) {
        Avatar(icon: "dog.fill", size: .small, borderColor: Theme.accentSecondary)
        Avatar(icon: "person.fill", size: .medium)
        Avatar(icon: "pawprint.fill", size: .large, borderColor: Theme.accent)
    }
    .padding()
    .background(Theme.background)
}
