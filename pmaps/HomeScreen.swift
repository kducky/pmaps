import SwiftUI

struct HomeScreen: View {
    @State private var activeTab: Tab = .map

    enum Tab { case map, profile }

    var body: some View {
        VStack(spacing: 0) {
            // Main content area
            ZStack {
                Theme.background
                // Content goes here
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            // Bottom navigation
            VStack(spacing: 0) {
                Divider()
                    .background(Theme.border)

                HStack(alignment: .center) {
                    // Map
                    Button {
                        activeTab = .map
                    } label: {
                        Image(systemName: activeTab == .map ? "map.fill" : "map")
                            .font(.system(size: 22))
                            .foregroundColor(activeTab == .map ? Theme.accent : Theme.textSecondary)
                            .frame(maxWidth: .infinity)
                    }

                    // Start Walk
                    Button("Start Walk") {}
                        .pmapsButtonStyle(.primary)
                        .padding(.horizontal, Theme.spacingSmall)

                    // Profile
                    Button {
                        activeTab = .profile
                    } label: {
                        Image(systemName: activeTab == .profile ? "person.fill" : "person")
                            .font(.system(size: 22))
                            .foregroundColor(activeTab == .profile ? Theme.accent : Theme.textSecondary)
                            .frame(maxWidth: .infinity)
                    }
                }
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.vertical, Theme.spacingMedium)
                .padding(.bottom, 8)
            }
            .background(Theme.cardBackground)
        }
        .ignoresSafeArea(edges: .bottom)
        .background(Theme.background.ignoresSafeArea())
    }
}

#Preview {
    HomeScreen()
}
