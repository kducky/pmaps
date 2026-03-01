//
//  DesignSystemPreview.swift
//  pmaps
//

import SwiftUI

struct DesignSystemPreview: View {
    @State private var chipSelection = 0
    @State private var textFieldValue = ""
    @State private var showToast = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.spacingLarge) {

                // MARK: - Colors
                sectionHeader("Colors")
                HStack(spacing: 12) {
                    colorSwatch("Background", Theme.background)
                    colorSwatch("Accent", Theme.accent)
                    colorSwatch("Secondary", Theme.accentSecondary)
                    colorSwatch("Destructive", Theme.destructive)
                }
                HStack(spacing: 12) {
                    colorSwatch("Text", Theme.textPrimary)
                    colorSwatch("Text 2", Theme.textSecondary)
                    colorSwatch("Card", Theme.cardBackground)
                    colorSwatch("Border", Theme.border)
                }
                HStack(spacing: 12) {
                    colorSwatch("Gold", Theme.gold)
                    colorSwatch("Silver", Theme.silver)
                    colorSwatch("Bronze", Theme.bronze)
                }

                // MARK: - Typography
                sectionHeader("Typography")
                Card {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Logo Font").font(Theme.logoFont)
                        Text("Title Font").font(Theme.titleFont)
                        Text("Headline Font").font(Theme.headlineFont)
                        Text("Body Font").font(Theme.bodyFont)
                        Text("Caption Font").font(Theme.captionFont)
                        Text("Stat Font").font(Theme.statFont)
                    }
                    .foregroundColor(Theme.textPrimary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                // MARK: - Buttons
                sectionHeader("Buttons")
                Card {
                    VStack(spacing: 12) {
                        Button("Primary Button") {}
                            .pmapsButtonStyle(.primary)
                        Button("Secondary Button") {}
                            .pmapsButtonStyle(.secondary)
                        Button("Destructive Button") {}
                            .pmapsButtonStyle(.destructive)
                        HStack(spacing: 12) {
                            Button("Disabled") {}
                                .pmapsButtonStyle(.primary, disabled: true)
                                .disabled(true)
                            Button(action: {}) {
                                Image(systemName: "plus")
                                    .font(.title3)
                            }
                            .pmapsButtonStyle(.icon)
                            Button(action: {}) {
                                Image(systemName: "heart.fill")
                                    .font(.title3)
                            }
                            .pmapsButtonStyle(.icon)
                        }
                    }
                    .frame(maxWidth: .infinity)
                }

                // MARK: - Cards
                sectionHeader("Cards")
                Card {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Morning Walk with Luna")
                            .font(Theme.headlineFont)
                            .foregroundColor(Theme.textPrimary)
                        Text("Today at 8:30 AM")
                            .font(Theme.captionFont)
                            .foregroundColor(Theme.textSecondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                // MARK: - Chips
                sectionHeader("Chips")
                HStack(spacing: Theme.spacingSmall) {
                    ForEach(["All", "Pee", "Poop", "POI"].indices, id: \.self) { index in
                        Chip(
                            label: ["All", "Pee", "Poop", "POI"][index],
                            isSelected: chipSelection == index
                        ) {
                            chipSelection = index
                        }
                    }
                }

                // MARK: - Stats
                sectionHeader("Stats")
                Card {
                    StatStrip(stats: [
                        ("2.4", "km"),
                        ("35", "min"),
                        ("12", "walks"),
                        ("3", "dogs")
                    ])
                }

                // MARK: - Progress
                sectionHeader("Progress")
                Card {
                    HStack(spacing: Theme.spacingLarge) {
                        ProgressRing(progress: 0.72)
                        ProgressRing(progress: 0.45, color: Theme.accentSecondary)
                        ProgressRing(progress: 1.0)
                    }
                    .frame(maxWidth: .infinity)
                }
                Card {
                    VStack(spacing: Theme.spacingMedium) {
                        ProgressBar(progress: 0.72, label: "Daily Goal", valueText: "72%")
                        ProgressBar(progress: 0.4, label: "XP to Level 5", valueText: "400/1000", color: Theme.accentSecondary)
                    }
                }

                // MARK: - Badges
                sectionHeader("Badges")
                Card {
                    HStack(spacing: Theme.spacingMedium) {
                        Badge(icon: "flame.fill", title: "5-Day Streak", isUnlocked: true)
                        Badge(icon: "star.fill", title: "Explorer", isUnlocked: true)
                        Badge(icon: "trophy.fill", title: "Champion", isUnlocked: false)
                        Badge(icon: "bolt.fill", title: "Speed Run", isUnlocked: false)
                    }
                    .frame(maxWidth: .infinity)
                }

                // MARK: - Leaderboard
                sectionHeader("Leaderboard")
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

                // MARK: - Avatars
                sectionHeader("Avatars")
                HStack(spacing: Theme.spacingMedium) {
                    Avatar(icon: "dog.fill", size: .small, borderColor: Theme.accentSecondary)
                    Avatar(icon: "person.fill", size: .medium)
                    Avatar(icon: "pawprint.fill", size: .large)
                }

                // MARK: - Inputs
                sectionHeader("Inputs")
                Card {
                    PTextField(label: "Dog Name", text: $textFieldValue, placeholder: "Enter name")
                }

                // MARK: - Feedback
                sectionHeader("Feedback")
                Toast(icon: "trophy.fill", message: "Achievement Unlocked!", color: Theme.accentSecondary)
                Toast(icon: "checkmark.circle.fill", message: "Walk completed!")

                // MARK: - Empty State
                sectionHeader("Empty State")
                Card {
                    EmptyState(
                        icon: "map",
                        title: "No Walks Yet",
                        subtitle: "Take your first walk to start tracking!",
                        buttonTitle: "Start Walking"
                    )
                }

                // MARK: - Map Markers
                sectionHeader("Map Markers")
                HStack(spacing: Theme.spacingLarge) {
                    VStack {
                        MapMarker(type: .pee)
                        Text("Pee").font(Theme.captionFont).foregroundColor(Theme.textSecondary)
                    }
                    VStack {
                        MapMarker(type: .poop)
                        Text("Poop").font(Theme.captionFont).foregroundColor(Theme.textSecondary)
                    }
                    VStack {
                        MapMarker(type: .poi)
                        Text("POI").font(Theme.captionFont).foregroundColor(Theme.textSecondary)
                    }
                }
                .frame(maxWidth: .infinity)

                Spacer(minLength: Theme.spacingXL)
            }
            .padding(Theme.spacingMedium)
        }
        .background(Theme.background)
    }

    // MARK: - Helpers

    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(Theme.titleFont)
            .foregroundColor(Theme.textPrimary)
            .padding(.top, Theme.spacingSmall)
    }

    private func colorSwatch(_ name: String, _ color: Color) -> some View {
        VStack(spacing: 4) {
            RoundedRectangle(cornerRadius: Theme.radiusSmall)
                .fill(color)
                .frame(width: 56, height: 40)
                .overlay(
                    RoundedRectangle(cornerRadius: Theme.radiusSmall)
                        .stroke(Theme.border, lineWidth: 1)
                )
            Text(name)
                .font(.system(size: 10, weight: .medium, design: .rounded))
                .foregroundColor(Theme.textSecondary)
        }
    }
}

#Preview("Design System") {
    DesignSystemPreview()
}
