//
//  MapMarker.swift
//  pmaps
//

import SwiftUI

enum MarkerType {
    case pee, poop, poi

    var emoji: String {
        switch self {
        case .pee: return "💧"
        case .poop: return "💩"
        case .poi: return "⭐"
        }
    }

    var color: Color {
        switch self {
        case .pee: return Color(red: 0.95, green: 0.85, blue: 0.2)
        case .poop: return Color(red: 0.6, green: 0.4, blue: 0.2)
        case .poi: return Color(red: 0.3, green: 0.6, blue: 0.9)
        }
    }
}

struct MapMarker: View {
    let type: MarkerType

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(type.color)
                    .frame(width: 36, height: 36)
                    .shadow(color: type.color.opacity(0.4), radius: 4, y: 2)

                Text(type.emoji)
                    .font(.system(size: 18))
            }

            // Pin tail
            Triangle()
                .fill(type.color)
                .frame(width: 14, height: 8)
                .offset(y: -2)
        }
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.move(to: CGPoint(x: rect.midX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
            path.closeSubpath()
        }
    }
}

#Preview("MapMarker") {
    HStack(spacing: Theme.spacingLarge) {
        MapMarker(type: .pee)
        MapMarker(type: .poop)
        MapMarker(type: .poi)
    }
    .padding()
    .background(Theme.background)
}
