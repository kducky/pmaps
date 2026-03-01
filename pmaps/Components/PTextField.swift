//
//  PTextField.swift
//  pmaps
//

import SwiftUI

struct PTextField: View {
    let label: String
    @Binding var text: String
    var placeholder: String = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(Theme.captionFont)
                .foregroundColor(isFocused ? Theme.accent : Theme.textSecondary)

            TextField(placeholder, text: $text)
                .font(Theme.bodyFont)
                .padding(12)
                .background(Theme.cardBackground)
                .cornerRadius(Theme.radiusMedium)
                .overlay(
                    RoundedRectangle(cornerRadius: Theme.radiusMedium)
                        .stroke(isFocused ? Theme.accent : Theme.border, lineWidth: isFocused ? 2 : 1)
                )
                .focused($isFocused)
                .animation(.easeInOut(duration: Theme.animationQuick), value: isFocused)
        }
    }
}

#Preview("TextField") {
    struct TextFieldPreview: View {
        @State private var name = ""
        @State private var breed = "Golden Retriever"
        var body: some View {
            VStack(spacing: Theme.spacingMedium) {
                PTextField(label: "Dog Name", text: $name, placeholder: "Enter name")
                PTextField(label: "Breed", text: $breed)
            }
            .padding()
            .background(Theme.background)
        }
    }
    return TextFieldPreview()
}
