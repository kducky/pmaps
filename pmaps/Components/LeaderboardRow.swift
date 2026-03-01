//
//  LeaderboardRow.swift
//  pmaps
//

import SwiftUI

struct LeaderboardRow: View {
    let rank: Int
    let name: String
    let value: String
    var avatarIcon: String = "person.fill"

    var body: some View {
        HStack(spacing: 12) {
            Text("\(rank)")
                .font(Theme.headlineFont)
                .foregroundColor(rankColor)
                .frame(width: 30)

            Avatar(icon: avatarIcon, size: .small, borderColor: rankColor)

            Text(name)
                .font(Theme.bodyFont.weight(.medium))
                .foregroundColor(Theme.textPrimary)

            Spacer()

            Text(value)
                .font(Theme.bodyFont.weight(.bold))
                .foregroundColor(Theme.textPrimary)
        }
        .padding(.vertical, 8)
    }

    private var rankColor: Color {
        switch rank {
        case 1: return Theme.gold
        case 2: return Theme.silver
        case 3: return Theme.bronze
        default: return Theme.textSecondary
        }
    }
}

#Preview("LeaderboardRow") {
    Card {
        VStack(spacing: 0) {
            LeaderboardRow(rank: 1, name: "Luna", value: "42.5 km")
            Divider()
            LeaderboardRow(rank: 2, name: "Max", value: "38.2 km")
            Divider()
            LeaderboardRow(rank: 3, name: "Bella", value: "35.1 km")
            Divider()
            LeaderboardRow(rank: 4, name: "Charlie", value: "28.7 km")
        }
    }
    .padding()
    .background(Theme.background)
}
