import SwiftUI

struct FocusBatchCompletionModal: View {
    let remainingTaskCount: Int
    let onLoadNext: () -> Void
    let onMaybeLater: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Capsule()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 48, height: 6)
                .padding(.top, 8)

            VStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.blue.opacity(0.85), Color.green.opacity(0.85)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 80, height: 80)

                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 36, weight: .semibold))
                        .foregroundColor(.white)
                }

                VStack(spacing: 8) {
                    Text("Great job!")
                        .font(Theme.Typography.title2)
                        .fontWeight(.bold)
                        .foregroundColor(Theme.Colors.textPrimary)

                    Text("You’ve completed this focus batch.")
                        .font(Theme.Typography.body)
                        .foregroundColor(Theme.Colors.textSecondary)
                        .multilineTextAlignment(.center)
                }

                if remainingTaskCount > 0 {
                    Text("You still have \(remainingTaskCount) task\(remainingTaskCount == 1 ? "" : "s") waiting in your queue.")
                        .font(Theme.Typography.footnote)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, Theme.Spacing.xl)
                }
            }
            .padding(.horizontal, Theme.Spacing.lg)

            VStack(spacing: 12) {
                Button(action: onLoadNext) {
                    HStack {
                        Text("Load next batch")
                        Image(systemName: "arrow.down.circle.fill")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.blue)
                    .cornerRadius(16)
                }

                Button(action: onMaybeLater) {
                    Text("Maybe later")
                        .font(.headline)
                        .foregroundColor(Color.blue)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.blue.opacity(0.2), lineWidth: 1)
                        )
                }
            }
            .padding(.horizontal, Theme.Spacing.lg)
            .padding(.bottom, Theme.Spacing.lg)
        }
        .background(
            RoundedRectangle(cornerRadius: 28)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.08), radius: 20, x: 0, y: 10)
        )
        .padding(.horizontal, Theme.Spacing.lg)
    }
}

#Preview {
    FocusBatchCompletionModal(remainingTaskCount: 7, onLoadNext: {}, onMaybeLater: {})
}
