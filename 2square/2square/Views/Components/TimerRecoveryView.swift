//
//  TimerRecoveryView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct TimerRecoveryView: View {
    let taskTitle: String
    let elapsedTime: TimeInterval
    let onAccept: () -> Void
    let onReject: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 24) {
            // Icon
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 60))
                .foregroundColor(.orange)
                .padding(.top, 20)

            // Title
            Text("Timer Recovery")
                .font(.title2)
                .fontWeight(.bold)

            // Message
            VStack(spacing: 12) {
                Text("Were you still working on:")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text(taskTitle)
                    .font(.headline)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                HStack(spacing: 8) {
                    Image(systemName: "timer")
                        .foregroundColor(.blue)
                    Text("Elapsed: \(formattedElapsedTime)")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                }
                .padding(.top, 8)
            }

            // Actions
            VStack(spacing: 12) {
                Button(action: {
                    onAccept()
                    dismiss()
                }) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                        Text("Save Time")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }

                Button(action: {
                    onReject()
                    dismiss()
                }) {
                    HStack {
                        Image(systemName: "xmark.circle.fill")
                        Text("Discard Time")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .foregroundColor(.red)
                    .cornerRadius(12)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .padding()
    }

    private var formattedElapsedTime: String {
        let hours = Int(elapsedTime) / 3600
        let minutes = (Int(elapsedTime) % 3600) / 60

        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }
}

#Preview {
    TimerRecoveryView(
        taskTitle: "Implement authentication system",
        elapsedTime: 3725,
        onAccept: {},
        onReject: {}
    )
}
