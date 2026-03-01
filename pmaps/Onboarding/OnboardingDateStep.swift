import SwiftUI

struct OnboardingDateStep: View {
    let step: Int
    let totalSteps: Int
    let sectionTitle: String
    let questionText: String
    @Binding var date: Date
    let onNext: () -> Void
    let onBack: () -> Void

    var body: some View {
        OnboardingStepView(
            step: step,
            totalSteps: totalSteps,
            sectionTitle: sectionTitle,
            questionText: questionText,
            canAdvance: true,
            onNext: onNext,
            onBack: onBack
        ) {
            DatePicker(
                "Birthday",
                selection: $date,
                in: ...Date.now,
                displayedComponents: .date
            )
            #if os(iOS)
            .datePickerStyle(.wheel)
            #endif
            .labelsHidden()
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var date = Date()
        var body: some View {
            OnboardingDateStep(
                step: 2,
                totalSteps: 7,
                sectionTitle: "Tell Us About Your Pet!",
                questionText: "When is their birthday?",
                date: $date,
                onNext: {},
                onBack: {}
            )
        }
    }
    return PreviewWrapper()
}
