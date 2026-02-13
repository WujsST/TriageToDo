import SwiftUI

/// Task 2: Create Welcome Page (AC: #1)
struct WelcomeScreen: View {
    @EnvironmentObject var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            VStack(spacing: 16) {
                HStack(spacing: 12) {
                    Image(systemName: "square.grid.2x2.fill")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundStyle(.white)
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(.ultraThinMaterial.opacity(0.5))
                        )

                    VStack(alignment: .leading, spacing: 6) {
                        Text("2square")
                            .font(.title2.weight(.semibold))
                            .foregroundStyle(.white)
                        Text("Honest triage for real work")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.8))
                    }
                }

                Text("Focus on ONE Task at a Time")
                    .font(.system(.largeTitle, design: .rounded).bold())
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)
                    .padding(.horizontal)

                Text("The honest productivity system for people who actually work")
                    .font(.title3.weight(.medium))
                    .foregroundStyle(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .padding(.horizontal)

            Spacer(minLength: 12)

            VStack(alignment: .leading, spacing: 16) {
                ValuePropRow(
                    icon: "checkmark.square",
                    title: "⬜ → ◧ → ◼ Three states, not two",
                    description: "Every task moves through Not Started, In Progress, and Done. No more binary lists."
                )

                ValuePropRow(
                    icon: "target",
                    title: "🎯 Exactly ONE in progress",
                    description: "We enforce a single in-progress task so you actually focus."
                )

                ValuePropRow(
                    icon: "timer",
                    title: "⏱️ Auto time tracking",
                    description: "Timers start/stop with state changes—no manual logging."
                )
            }
            .padding(20)
            .frame(maxWidth: .infinity)
            .background(.ultraThinMaterial)
            .cornerRadius(24)
            .padding(.horizontal)

            Spacer()

            Button(action: {
                viewModel.nextPage()
            }) {
                Text("Next")
                    .font(.headline.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(colors: [.blue, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .foregroundStyle(.white)
                    .cornerRadius(14)
                    .shadow(color: .blue.opacity(0.25), radius: 12, y: 6)
            }
            .padding(.horizontal)
            .padding(.bottom, 24)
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
                .foregroundColor(.white)
                .frame(width: 30)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.8))
            }
        }
    }
}

// MARK: - Preview
#Preview {
    WelcomeScreen()
        .environmentObject(OnboardingViewModel(onComplete: {}))
}
