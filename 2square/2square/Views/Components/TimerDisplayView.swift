//
//  TimerDisplayView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct TimerDisplayView: View {
    let duration: TimeInterval
    var compact: Bool = false

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "timer")
                .font(.caption)
                .foregroundColor(.blue)

            Text(formattedDuration)
                .font(compact ? .caption : .subheadline)
                .fontWeight(.medium)
                .foregroundColor(.blue)
                .monospacedDigit()
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.blue.opacity(0.1))
        )
    }

    private var formattedDuration: String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60
        let seconds = Int(duration) % 60

        if hours > 0 {
            return String(format: "%d:%02d:%02d", hours, minutes, seconds)
        } else {
            return String(format: "%02d:%02d", minutes, seconds)
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        TimerDisplayView(duration: 45)
        TimerDisplayView(duration: 125)
        TimerDisplayView(duration: 3661)
        TimerDisplayView(duration: 7325, compact: true)
    }
    .padding()
}
