import SwiftUI

/// Final onboarding screen with completion button - v2.0
struct CompletionScreen: View {
    let onComplete: () -> Void

    var body: some View {
        VStack(spacing: 28) {
            Spacer()

            // Success icon
            ZStack {
                Circle()
                    .fill(Color(hex: "34C759").opacity(0.1))
                    .frame(width: 120, height: 120)

                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 70))
                    .foregroundColor(Color(hex: "34C759"))
            }

            Text("You're Ready!")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(.primary)

            Text("You now understand the Triage system.\nLet's start being productive.")
                .font(.system(size: 17))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            Spacer()

            BlackCTA(title: "Let's Go!", action: onComplete)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }
    }
}



// MARK: - Preview
#Preview {
    CompletionScreen(onComplete: {
        print("Onboarding completed!")
    })
}
