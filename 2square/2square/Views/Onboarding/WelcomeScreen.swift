import SwiftUI

/// Task 2: Create Welcome Page (AC: #1)
struct WelcomeScreen: View {
    @EnvironmentObject var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: 30) {
            Spacer()

            // App logo placeholder
            Image(systemName: "square.grid.2x2.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue.gradient)

            // Headline
            Text("Focus on ONE Task at a Time")
                .font(.largeTitle)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            // Subheadline
            Text("The honest productivity system for people who actually work")
                .font(.title3)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            // Value propositions
            VStack(alignment: .leading, spacing: 20) {
                ValuePropRow(
                    icon: "checkmark.square",
                    title: "⬜→◧→◼ Three states, not two",
                    description: "Tasks have three states: Not Started, In Progress, and Done"
                )

                ValuePropRow(
                    icon: "target",
                    title: "🎯 Focus on ONE task in progress",
                    description: "Only one task can be in progress at a time"
                )

                ValuePropRow(
                    icon: "timer",
                    title: "⏱️ Automatic time tracking",
                    description: "See exactly how long tasks take"
                )
            }
            .padding(.horizontal)

            Spacer()

            // Next button
            Button(action: {
                viewModel.nextPage()
            }) {
                Text("Next")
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

/// Reusable value proposition row component
struct ValuePropRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 30)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)

                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
}

// MARK: - Preview
#Preview {
    WelcomeScreen()
        .environmentObject(OnboardingViewModel(onComplete: {}))
}
