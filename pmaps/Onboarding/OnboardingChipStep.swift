import SwiftUI

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrange(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrange(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(
                at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y),
                proposal: .unspecified
            )
        }
    }

    private func arrange(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, positions: [CGPoint]) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0
        var totalHeight: CGFloat = 0
        var totalWidth: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth && x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
            totalWidth = max(totalWidth, x - spacing)
            totalHeight = y + rowHeight
        }

        return (CGSize(width: totalWidth, height: totalHeight), positions)
    }
}

struct OnboardingChipStep: View {
    let step: Int
    let totalSteps: Int
    let sectionTitle: String
    let questionText: String
    let options: [String]
    @Binding var selected: Set<String>
    let onNext: () -> Void
    let onBack: () -> Void

    @State private var customText = ""

    var body: some View {
        OnboardingStepView(
            step: step,
            totalSteps: totalSteps,
            sectionTitle: sectionTitle,
            questionText: questionText,
            canAdvance: !selected.isEmpty,
            onNext: onNext,
            onBack: onBack
        ) {
            VStack(spacing: Theme.spacingMedium) {
                FlowLayout(spacing: Theme.spacingSmall) {
                    ForEach(allOptions, id: \.self) { option in
                        Chip(label: option, isSelected: selected.contains(option)) {
                            if selected.contains(option) {
                                selected.remove(option)
                            } else {
                                selected.insert(option)
                            }
                        }
                    }
                }

                HStack(spacing: Theme.spacingSmall) {
                    PTextField(label: "Add your own", text: $customText, placeholder: "Type and press return")
                        .onSubmit { addCustomChip() }
                }
            }
        }
    }

    private var allOptions: [String] {
        let custom = selected.subtracting(options).sorted()
        return options + custom
    }

    private func addCustomChip() {
        let trimmed = customText.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        selected.insert(trimmed)
        customText = ""
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var selected: Set<String> = ["Treats"]
        var body: some View {
            OnboardingChipStep(
                step: 4,
                totalSteps: 7,
                sectionTitle: "Tell Us About Your Pet!",
                questionText: "What do they like?",
                options: ["Fetch", "Swimming", "Belly Rubs", "Treats", "Walks", "Cuddles", "Tug of War", "Zoomies"],
                selected: $selected,
                onNext: {},
                onBack: {}
            )
        }
    }
    return PreviewWrapper()
}
