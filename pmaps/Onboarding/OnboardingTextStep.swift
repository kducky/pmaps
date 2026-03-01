import SwiftUI

struct OnboardingTextStep: View {
    let step: Int
    let totalSteps: Int
    let sectionTitle: String
    let questionText: String
    let fieldLabel: String
    let placeholder: String
    @Binding var text: String
    let onNext: () -> Void
    let onBack: () -> Void

    @FocusState private var isFocused: Bool

    var body: some View {
        OnboardingStepView(
            step: step,
            totalSteps: totalSteps,
            sectionTitle: sectionTitle,
            questionText: questionText,
            canAdvance: !text.trimmingCharacters(in: .whitespaces).isEmpty,
            onNext: onNext,
            onBack: onBack
        ) {
            PTextField(label: fieldLabel, text: $text, placeholder: placeholder)
                .focused($isFocused)
                .onSubmit { if !text.trimmingCharacters(in: .whitespaces).isEmpty { onNext() } }
        }
        .onAppear { isFocused = true }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var name = ""
        var body: some View {
            OnboardingTextStep(
                step: 0,
                totalSteps: 7,
                sectionTitle: "About You!",
                questionText: "What is your name?",
                fieldLabel: "Your Name",
                placeholder: "Enter your name",
                text: $name,
                onNext: {},
                onBack: {}
            )
        }
    }
    return PreviewWrapper()
}
