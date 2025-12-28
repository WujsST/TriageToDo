//
//  EmptyStateView.swift
//  2square
//
//  Created by AI Dev Agent on 27/12/2025.
//

import SwiftUI

struct EmptyStateView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some View {
        VStack(spacing: 20) {
            // Icon
            Image(systemName: "checklist")
                .font(.system(size: 60))
                .foregroundColor(.gray)

            // Main message
            Text("No tasks yet")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.primary)

            // Subtitle
            Text("Tap + to create your first task")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            // Optional onboarding link (only show if not completed)
            if !hasCompletedOnboarding {
                Text("Or complete the onboarding quiz to get started")
                    .font(.subheadline)
                    .foregroundColor(.blue)
                    .multilineTextAlignment(.center)
                    .padding(.top, 8)
            }
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Preview

struct EmptyStateView_Previews: PreviewProvider {
    static var previews: some View {
        EmptyStateView()
    }
}
