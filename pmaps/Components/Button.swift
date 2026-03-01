//
//  Button.swift
//  pmaps
//

import SwiftUI

enum ButtonVariant {
    case primary, secondary, destructive, icon
}

struct PmapsButtonStyle: ButtonStyle {
    let variant: ButtonVariant
    let isDisabled: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Theme.bodyFont.weight(.semibold))
            .foregroundColor(foregroundColor)
            .padding(.horizontal, variant == .icon ? 0 : Theme.spacingMedium)
            .padding(.vertical, variant == .icon ? 0 : 12)
            .frame(minWidth: variant == .icon ? 44 : 0, minHeight: 44)
            .background(backgroundView)
            .clipShape(shape)
            .overlay(overlayView)
            .opacity(isDisabled ? 0.5 : 1.0)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.spring(response: Theme.bounceResponse, dampingFraction: Theme.bounceDamping), value: configuration.isPressed)
    }

    private var foregroundColor: Color {
        switch variant {
        case .primary: return .white
        case .secondary: return Theme.accent
        case .destructive: return .white
        case .icon: return Theme.accent
        }
    }

    @ViewBuilder
    private var backgroundView: some View {
        switch variant {
        case .primary: RoundedRectangle(cornerRadius: Theme.radiusMedium).fill(Theme.accent)
        case .secondary: RoundedRectangle(cornerRadius: Theme.radiusMedium).fill(Color.clear)
        case .destructive: RoundedRectangle(cornerRadius: Theme.radiusMedium).fill(Theme.destructive)
        case .icon: Circle().fill(Theme.accent.opacity(0.12))
        }
    }

    @ViewBuilder
    private var overlayView: some View {
        switch variant {
        case .secondary:
            shape.stroke(Theme.accent, lineWidth: 2)
        default:
            EmptyView()
        }
    }

    private var shape: AnyShape {
        switch variant {
        case .icon: return AnyShape(Circle())
        default: return AnyShape(RoundedRectangle(cornerRadius: Theme.radiusMedium))
        }
    }
}

extension View {
    func pmapsButtonStyle(_ variant: ButtonVariant, disabled: Bool = false) -> some View {
        self.buttonStyle(PmapsButtonStyle(variant: variant, isDisabled: disabled))
    }
}

#Preview("Buttons") {
    VStack(spacing: Theme.spacingMedium) {
        Button("Start Walk") {}
            .pmapsButtonStyle(.primary)

        Button("View Details") {}
            .pmapsButtonStyle(.secondary)

        Button("Delete") {}
            .pmapsButtonStyle(.destructive)

        Button("Disabled") {}
            .pmapsButtonStyle(.primary, disabled: true)
            .disabled(true)

        Button(action: {}) {
            Image(systemName: "plus")
                .font(.title3)
        }
        .pmapsButtonStyle(.icon)
    }
    .padding()
    .background(Theme.background)
}
