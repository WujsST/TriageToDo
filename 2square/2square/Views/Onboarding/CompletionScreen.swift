import SwiftUI

/// Final onboarding screen with completion button
struct CompletionScreen: View {
    let onComplete: () -> Void

    var body: some View {
        VStack(spacing: 30) {
            Spacer()

            // Success icon
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.green.gradient)

            // Completion message
            Text("You're Ready!")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("You now understand the Triage system.\nLet's start being productive.")
                .font(.title3)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            // Get Started button
            Button(action: onComplete) {
                Text("Get Started")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
    }
}

// MARK: - Preview
#Preview {
    CompletionScreen(onComplete: {
        print("Onboarding completed!")
    })
}
