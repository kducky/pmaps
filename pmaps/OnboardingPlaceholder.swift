//
//  OnboardingPlaceholder.swift
//  pmaps
//
//  Created by Karina See on 2/28/26.
//

import SwiftUI

struct OnboardingPlaceholder: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "pawprint.fill")
                .font(.system(size: 50))

            Text("Onboarding coming soon")
                .font(.title2)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    OnboardingPlaceholder()
}
