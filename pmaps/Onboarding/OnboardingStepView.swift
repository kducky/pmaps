import SwiftUI

struct OnboardingStepView<Content: View>: View {
    let step: Int
    let totalSteps: Int
    let sectionTitle: String
    let questionText: String
    let canAdvance: Bool
    let onNext: () -> Void
    let onBack: () -> Void
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(spacing: 0) {
            // Progress bar
            ProgressBar(progress: Double(step + 1) / Double(totalSteps))
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.top, Theme.spacingSmall)

            // Back button + section label
            HStack {
                if step > 0 {
                    Button(action: onBack) {
                        Image(systemName: "chevron.left")
                            .font(.title3.weight(.semibold))
                            .foregroundColor(Theme.accent)
                    }
                }

                Spacer()

                Text(sectionTitle)
                    .font(Theme.captionFont)
                    .foregroundColor(Theme.textSecondary)

                Spacer()

                // Balance the back button
                if step > 0 {
                    Color.clear
                        .frame(width: 24, height: 24)
                }
            }
            .padding(.horizontal, Theme.spacingMedium)
            .padding(.top, Theme.spacingMedium)

            Spacer()

            // Question text
            Text(questionText)
                .font(Theme.titleFont)
                .foregroundColor(Theme.textPrimary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.top, Theme.spacingLarge)

            // Content
            content()
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.top, Theme.spacingLarge)

            Spacer()

            // Next button
            Button("Next") { onNext() }
                .pmapsButtonStyle(.primary, disabled: !canAdvance)
                .disabled(!canAdvance)
                .frame(maxWidth: .infinity)
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.bottom, Theme.spacingLarge)
        }
        .background(Theme.background)
    }
}

#Preview {
    OnboardingStepView(
        step: 1,
        totalSteps: 7,
        sectionTitle: "Tell Us About Your Pet!",
        questionText: "What is your pet's name?",
        canAdvance: true,
        onNext: {},
        onBack: {}
    ) {
        Text("Content goes here")
            .font(Theme.bodyFont)
            .foregroundColor(Theme.textSecondary)
    }
}
