//
//  StatStrip.swift
//  pmaps
//

import SwiftUI

struct StatStrip: View {
    let stats: [(value: String, label: String)]

    var body: some View {
        HStack {
            ForEach(Array(stats.enumerated()), id: \.offset) { index, stat in
                if index > 0 {
                    Divider()
                        .frame(height: 40)
                        .foregroundColor(Theme.border)
                }
                StatDisplay(value: stat.value, label: stat.label)
                    .frame(maxWidth: .infinity)
            }
        }
    }
}

#Preview("StatStrip") {
    Card {
        StatStrip(stats: [
            ("2.4", "km"),
            ("35", "min"),
            ("12", "walks"),
            ("3", "dogs")
        ])
    }
    .padding()
    .background(Theme.background)
}
