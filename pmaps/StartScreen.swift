//
//  StartScreen.swift
//  pmaps
//
//  Created by Karina See on 2/28/26.
//

import SwiftUI

struct StartScreen: View {
    let onStart: () -> Void
    let onHome: () -> Void

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            Image(systemName: "dog.fill")
                .font(.system(size: 80))

            Text("pmaps")
                .font(.largeTitle)
                .bold()

            Spacer()

            VStack(spacing: 0) {
                Divider()
                Button {
                    onStart()
                } label: {
                    HStack {
                        Text("Onboarding")
                            .font(Theme.bodyFont)
                            .foregroundColor(Theme.textPrimary)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(Theme.textSecondary)
                    }
                    .padding(.horizontal, Theme.spacingMedium)
                    .padding(.vertical, Theme.spacingMedium)
                }
                Divider()
                Button {
                    onHome()
                } label: {
                    HStack {
                        Text("Home")
                            .font(Theme.bodyFont)
                            .foregroundColor(Theme.textPrimary)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(Theme.textSecondary)
                    }
                    .padding(.horizontal, Theme.spacingMedium)
                    .padding(.vertical, Theme.spacingMedium)
                }
                Divider()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.background.ignoresSafeArea())
    }
}

#Preview {
    StartScreen(onStart: {}, onHome: {})
}
