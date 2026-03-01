//
//  Toast.swift
//  pmaps
//

import SwiftUI

struct Toast: View {
    let icon: String
    let message: String
    var color: Color = Theme.accent

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.body.weight(.semibold))
                .foregroundColor(color)

            Text(message)
                .font(Theme.bodyFont.weight(.medium))
                .foregroundColor(Theme.textPrimary)

            Spacer()
        }
        .padding(.horizontal, Theme.spacingMedium)
        .padding(.vertical, 12)
        .background(Theme.cardBackground)
        .cornerRadius(Theme.radiusMedium)
        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: Theme.shadowY)
    }
}

struct ToastModifier: ViewModifier {
    @Binding var isPresented: Bool
    let icon: String
    let message: String
    var duration: Double = 2.5

    func body(content: Content) -> some View {
        ZStack(alignment: .top) {
            content

            if isPresented {
                Toast(icon: icon, message: message)
                    .padding(.horizontal)
                    .padding(.top, 8)
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
                            withAnimation(.easeInOut(duration: Theme.animationDefault)) {
                                isPresented = false
                            }
                        }
                    }
                    .zIndex(999)
            }
        }
        .animation(.spring(response: Theme.bounceResponse, dampingFraction: Theme.bounceDamping), value: isPresented)
    }
}

extension View {
    func toast(isPresented: Binding<Bool>, icon: String, message: String) -> some View {
        modifier(ToastModifier(isPresented: isPresented, icon: icon, message: message))
    }
}

#Preview("Toast") {
    VStack(spacing: Theme.spacingMedium) {
        Toast(icon: "trophy.fill", message: "Achievement Unlocked!", color: Theme.accentSecondary)
        Toast(icon: "checkmark.circle.fill", message: "Walk completed!")
        Toast(icon: "flame.fill", message: "5 day streak!", color: Theme.destructive)
    }
    .padding()
    .background(Theme.background)
}
