import SwiftUI
import PhotosUI

struct OnboardingPhotoStep: View {
    let step: Int
    let totalSteps: Int
    let sectionTitle: String
    let questionText: String
    @Binding var photoData: Data?
    let onNext: () -> Void
    let onBack: () -> Void
    let onSkip: () -> Void

    @State private var selectedItem: PhotosPickerItem?

    var body: some View {
        VStack(spacing: 0) {
            // Progress bar
            ProgressBar(progress: Double(step + 1) / Double(totalSteps))
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.top, Theme.spacingSmall)

            // Back button + section label
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.title3.weight(.semibold))
                        .foregroundColor(Theme.accent)
                }

                Spacer()

                Text(sectionTitle)
                    .font(Theme.captionFont)
                    .foregroundColor(Theme.textSecondary)

                Spacer()

                Color.clear
                    .frame(width: 24, height: 24)
            }
            .padding(.horizontal, Theme.spacingMedium)
            .padding(.top, Theme.spacingMedium)

            // Question text
            Text(questionText)
                .font(Theme.titleFont)
                .foregroundColor(Theme.textPrimary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.top, Theme.spacingLarge)

            // Photo picker area
            PhotosPicker(selection: $selectedItem, matching: .images) {
                if let photoData, let image = photoImage(from: photoData) {
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 160, height: 160)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Theme.accent, lineWidth: 3))
                } else {
                    ZStack {
                        Circle()
                            .fill(Theme.accent.opacity(0.12))
                            .frame(width: 160, height: 160)
                            .overlay(Circle().stroke(Theme.border, lineWidth: 2))

                        VStack(spacing: Theme.spacingSmall) {
                            Image(systemName: "camera.fill")
                                .font(.system(size: 36))
                                .foregroundColor(Theme.accent)
                            Text("Tap to add")
                                .font(Theme.captionFont)
                                .foregroundColor(Theme.textSecondary)
                        }
                    }
                }
            }
            .padding(.top, Theme.spacingLarge)
            .onChange(of: selectedItem) { _, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                        photoData = data
                    }
                }
            }

            Spacer()

            // Buttons
            VStack(spacing: Theme.spacingSmall) {
                Button("Next") { onNext() }
                    .pmapsButtonStyle(.primary, disabled: photoData == nil)
                    .disabled(photoData == nil)
                    .frame(maxWidth: .infinity)

                Button("Skip for now") { onSkip() }
                    .pmapsButtonStyle(.secondary)
                    .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, Theme.spacingMedium)
            .padding(.bottom, Theme.spacingLarge)
        }
        .background(Theme.background)
    }

    private func photoImage(from data: Data) -> Image? {
        #if os(iOS)
        guard let uiImage = UIImage(data: data) else { return nil }
        return Image(uiImage: uiImage)
        #else
        guard let nsImage = NSImage(data: data) else { return nil }
        return Image(nsImage: nsImage)
        #endif
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var photoData: Data?
        var body: some View {
            OnboardingPhotoStep(
                step: 6,
                totalSteps: 7,
                sectionTitle: "Tell Us About Your Pet!",
                questionText: "Add a photo!",
                photoData: $photoData,
                onNext: {},
                onBack: {},
                onSkip: {}
            )
        }
    }
    return PreviewWrapper()
}
