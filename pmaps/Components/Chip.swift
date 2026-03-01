//
//  Chip.swift
//  pmaps
//

import SwiftUI

struct Chip: View {
    let label: String
    let isSelected: Bool
    var onTap: (() -> Void)? = nil

    var body: some View {
        Text(label)
            .font(Theme.captionFont)
            .foregroundColor(isSelected ? .white : Theme.accent)
            .padding(.horizontal, 14)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(isSelected ? Theme.accent : Color.clear)
            )
            .overlay(
                Capsule()
                    .stroke(Theme.accent, lineWidth: isSelected ? 0 : 1.5)
            )
            .onTapGesture { onTap?() }
            .animation(.easeInOut(duration: Theme.animationQuick), value: isSelected)
    }
}

#Preview("Chips") {
    HStack(spacing: Theme.spacingSmall) {
        Chip(label: "All", isSelected: true)
        Chip(label: "Pee", isSelected: false)
        Chip(label: "Poop", isSelected: false)
        Chip(label: "POI", isSelected: false)
    }
    .padding()
    .background(Theme.background)
}
