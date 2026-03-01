import SwiftUI

struct OnboardingFlow: View {
    let onComplete: () -> Void

    @State private var step = 0
    @State private var slideForward = true

    // Collected data
    @State private var userName = ""
    @State private var petName = ""
    @State private var petBirthday = Date()
    @State private var petBreed = ""
    @State private var petLikes: Set<String> = []
    @State private var petHobbies: Set<String> = []
    @State private var petPhotoData: Data?

    private let totalSteps = 7

    var body: some View {
        Group {
            switch step {
            case 0:
                OnboardingTextStep(
                    step: 0, totalSteps: totalSteps,
                    sectionTitle: "About You!",
                    questionText: "What is your name?",
                    fieldLabel: "Your Name",
                    placeholder: "Enter your name",
                    text: $userName,
                    onNext: advance,
                    onBack: {}
                )
            case 1:
                OnboardingTextStep(
                    step: 1, totalSteps: totalSteps,
                    sectionTitle: "Tell Us About Your Pet!",
                    questionText: "What is your pet's name?",
                    fieldLabel: "Pet Name",
                    placeholder: "Enter their name",
                    text: $petName,
                    onNext: advance,
                    onBack: goBack
                )
            case 2:
                OnboardingDateStep(
                    step: 2, totalSteps: totalSteps,
                    sectionTitle: "Tell Us About Your Pet!",
                    questionText: "When is their birthday?",
                    date: $petBirthday,
                    onNext: advance,
                    onBack: goBack
                )
            case 3:
                OnboardingTextStep(
                    step: 3, totalSteps: totalSteps,
                    sectionTitle: "Tell Us About Your Pet!",
                    questionText: "What breed are they?",
                    fieldLabel: "Breed",
                    placeholder: "Enter their breed",
                    text: $petBreed,
                    onNext: advance,
                    onBack: goBack
                )
            case 4:
                OnboardingChipStep(
                    step: 4, totalSteps: totalSteps,
                    sectionTitle: "Tell Us About Your Pet!",
                    questionText: "What do they like?",
                    options: ["Fetch", "Swimming", "Belly Rubs", "Treats", "Walks", "Cuddles", "Tug of War", "Zoomies"],
                    selected: $petLikes,
                    onNext: advance,
                    onBack: goBack
                )
            case 5:
                OnboardingChipStep(
                    step: 5, totalSteps: totalSteps,
                    sectionTitle: "Tell Us About Your Pet!",
                    questionText: "What are their hobbies?",
                    options: ["Napping", "Exploring", "Digging", "Chasing Squirrels", "Playing", "Sniffing", "Sunbathing", "People Watching"],
                    selected: $petHobbies,
                    onNext: advance,
                    onBack: goBack
                )
            case 6:
                OnboardingPhotoStep(
                    step: 6, totalSteps: totalSteps,
                    sectionTitle: "Tell Us About Your Pet!",
                    questionText: "Add a photo!",
                    photoData: $petPhotoData,
                    onNext: { onComplete() },
                    onBack: goBack,
                    onSkip: { onComplete() }
                )
            default:
                EmptyView()
            }
        }
        .id(step)
        .transition(slideForward
            ? .asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading))
            : .asymmetric(insertion: .move(edge: .leading), removal: .move(edge: .trailing))
        )
    }

    private func advance() {
        slideForward = true
        withAnimation(.easeInOut(duration: Theme.animationDefault)) {
            step += 1
        }
    }

    private func goBack() {
        slideForward = false
        withAnimation(.easeInOut(duration: Theme.animationDefault)) {
            step -= 1
        }
    }
}

#Preview {
    OnboardingFlow(onComplete: {})
}
