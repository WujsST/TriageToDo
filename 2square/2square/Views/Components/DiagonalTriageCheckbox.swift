//
//  DiagonalTriageCheckbox.swift
//  2square
//
//  Created by UX Designer Agent on 31/12/2024.
//

import SwiftUI

/// Custom checkbox with diagonal fill animation for triage workflow
/// States: notStarted (⬜) -> inProgress (◧ diagonal) -> completed (◼)
struct DiagonalTriageCheckbox: View {
    let state: TodoTaskState
    let size: CGFloat
    var onTap: () -> Void
    var timerDuration: TimeInterval? // Optional timer duration for badge

    // Animation state
    @State private var animationProgress: CGFloat = 0
    @State private var badgeScale: CGFloat = 1.0

    init(state: TodoTaskState, size: CGFloat = 40, timerDuration: TimeInterval? = nil, onTap: @escaping () -> Void) {
        self.state = state
        self.size = size
        self.timerDuration = timerDuration
        self.onTap = onTap
    }

    var body: some View {
        Button(action: handleTap) {
            ZStack {
                // Background square (outline)
                RoundedRectangle(cornerRadius: 6)
                    .strokeBorder(borderColor, lineWidth: 2)
                    .frame(width: size, height: size)
                    .background(
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.white)
                    )

                // Diagonal fill overlay for in-progress state
                if state == .inProgress {
                    DiagonalFillShape(progress: animationProgress)
                        .fill(Theme.Colors.triageInProgress)
                        .frame(width: size, height: size)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                }

                // Full fill for completed state
                else if state == .completed {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Theme.Colors.triageCompleted)
                        .frame(width: size, height: size)
                }

                // Checkmark for completed state
                if state == .completed {
                    Image(systemName: "checkmark")
                        .font(.system(size: size * 0.5, weight: .bold))
                        .foregroundColor(.white)
                }

                // Timer badge (top-right corner) for in-progress with active timer
                if state == .inProgress, let duration = timerDuration {
                    TimerBadgeView(duration: duration, badgeScale: badgeScale)
                        .offset(x: size * 0.32, y: -size * 0.32)
                }
            }
        }
        .buttonStyle(ScaleButtonStyle())
        .onChange(of: state) { _, newState in
            animateStateChange(to: newState)
            // Stop badge pulse if not in progress
            if newState != .inProgress {
                withAnimation { badgeScale = 1.0 }
            }
        }
        .onAppear {
            // Initialize animation progress based on initial state
            animationProgress = state == .inProgress ? 1.0 : 0.0

            // Start pulsing animation for timer badge only once
            if state == .inProgress && timerDuration != nil && badgeScale == 1.0 {
                startBadgePulse()
            }
        }
        .accessibilityLabel(accessibilityLabel)
        .accessibilityHint(accessibilityHint)
        .accessibilityAddTraits(.isButton)
    }

    private var borderColor: Color {
        switch state {
        case .notStarted: return Theme.Colors.triageEmpty
        case .inProgress: return Theme.Colors.triageInProgress
        case .completed: return Theme.Colors.triageCompleted
        }
    }

    private func handleTap() {
        // Trigger haptic feedback before state change
        switch state {
        case .notStarted:
            HapticFeedback.light()
        case .inProgress:
            HapticFeedback.medium()
        case .completed:
            HapticFeedback.light()
        }

        onTap()
    }

    private func animateStateChange(to newState: TodoTaskState) {
        switch newState {
        case .notStarted:
            withAnimation(.easeInOut(duration: 0.25)) {
                animationProgress = 0.0
            }
        case .inProgress:
            withAnimation(.easeInOut(duration: 0.25)) {
                animationProgress = 1.0
            }
            // Start badge pulse only if timer exists
            if timerDuration != nil && badgeScale == 1.0 {
                startBadgePulse()
            }
        case .completed:
            // Smooth completion animation
            withAnimation(.easeInOut(duration: 0.2)) {
                animationProgress = 1.0
            }
        }
    }

    private func startBadgePulse() {
        withAnimation(
            Animation.easeInOut(duration: 1.0)
                .repeatForever(autoreverses: true)
        ) {
            badgeScale = 1.1
        }
    }

    // MARK: - Accessibility

    private var accessibilityLabel: String {
        switch state {
        case .notStarted: return "Start task"
        case .inProgress: return "Complete task"
        case .completed: return "Task completed"
        }
    }

    private var accessibilityHint: String {
        switch state {
        case .notStarted: return "Double tap to start working on this task"
        case .inProgress: return "Double tap to mark as completed"
        case .completed: return "Task is done"
        }
    }
}

// MARK: - Custom Shape for Diagonal Fill Animation

/// Custom Shape for diagonal fill animation (bottom-left to top-right)
struct DiagonalFillShape: Shape {
    var progress: CGFloat

    var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    func path(in rect: CGRect) -> Path {
        var path = Path()

        // Create diagonal triangle fill from bottom-left to top-right
        // Progress 0.0 = empty, 1.0 = half-filled diagonal triangle

        let fillAmount = progress * rect.width

        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))

        if fillAmount <= rect.width {
            // Triangle growing from bottom-left corner
            path.addLine(to: CGPoint(x: rect.minX + fillAmount, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY - fillAmount))
        }

        path.closeSubpath()
        return path
    }
}

// MARK: - Timer Badge Component

/// Small circular badge showing elapsed timer duration
struct TimerBadgeView: View {
    let duration: TimeInterval
    let badgeScale: CGFloat

    var body: some View {
        Text(formattedTime)
            .font(.system(size: 9, weight: .semibold, design: .rounded))
            .foregroundColor(.white)
            .padding(.horizontal, 4)
            .padding(.vertical, 2)
            .background(
                Capsule()
                    .fill(Theme.Colors.accent)
                    .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 1)
            )
            .scaleEffect(badgeScale)
    }

    private var formattedTime: String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

// MARK: - Button Style with Scale Animation

/// Button style with subtle scale animation on press
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(Theme.Animation.quick, value: configuration.isPressed)
    }
}

// MARK: - Preview

#Preview("Triage States") {
    VStack(spacing: 24) {
        HStack(spacing: 16) {
            DiagonalTriageCheckbox(state: .notStarted, size: 60) {}
            Text("Not Started")
                .font(Theme.Typography.body)
        }

        HStack(spacing: 16) {
            DiagonalTriageCheckbox(state: .inProgress, size: 60) {}
            Text("In Progress (Diagonal)")
                .font(Theme.Typography.body)
        }

        HStack(spacing: 16) {
            DiagonalTriageCheckbox(state: .completed, size: 60) {}
            Text("Completed")
                .font(Theme.Typography.body)
        }
    }
    .padding()
}
