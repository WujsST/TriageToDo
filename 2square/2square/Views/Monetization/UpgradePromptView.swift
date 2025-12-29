//
//  UpgradePromptView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct UpgradePromptView: View {
    let message: String
    let currentTier: SubscriptionTier
    let onDismiss: () -> Void
    let onUpgrade: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            // Icon
            Image(systemName: "star.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(.orange)

            // Title
            Text("Upgrade Required")
                .font(.title2)
                .fontWeight(.bold)

            // Message
            Text(message)
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)

            // Current Tier Info
            VStack(spacing: 8) {
                Text("Current Plan: \(currentTier.displayName)")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text(currentTier.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)

            // Available Tiers
            VStack(spacing: 12) {
                if currentTier != .basic {
                    TierOptionView(
                        tier: .basic,
                        isRecommended: currentTier == .free
                    )
                }

                if currentTier != .pro {
                    TierOptionView(
                        tier: .pro,
                        isRecommended: true
                    )
                }
            }
            .padding(.horizontal)

            // Actions
            VStack(spacing: 12) {
                Button(action: {
                    onUpgrade()
                }) {
                    Text("Upgrade Now")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }

                Button(action: {
                    onDismiss()
                }) {
                    Text("Maybe Later")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .padding(.horizontal)
        }
        .padding()
    }
}

// MARK: - Tier Option View

struct TierOptionView: View {
    let tier: SubscriptionTier
    let isRecommended: Bool

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(tier.displayName)
                        .font(.headline)

                    if isRecommended {
                        Text("RECOMMENDED")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.orange)
                            .cornerRadius(4)
                    }
                }

                Text(tier.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(10)
    }
}

// MARK: - Preview

struct UpgradePromptView_Previews: PreviewProvider {
    static var previews: some View {
        UpgradePromptView(
            message: "Your Free plan allows up to 3 focus tasks. Upgrade to select more.",
            currentTier: .free,
            onDismiss: {},
            onUpgrade: {}
        )
        .previewLayout(.sizeThatFits)
    }
}
