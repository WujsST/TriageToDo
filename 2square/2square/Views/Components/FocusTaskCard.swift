//
//  FocusTaskCard.swift
//  2square
//
//  Created by UX Designer Agent on 31/12/2024.
//

import SwiftUI

/// Minimalist task card for Focus screen following UX Design Specification
struct FocusTaskCard: View {
    let task: TodoTask
    let priorityNumber: Int
    let onTriageTap: () -> Void
    @ObservedObject var timeTrackingService: TimeTrackingService

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            // Triage checkbox (left) with optional timer badge
            DiagonalTriageCheckbox(
                state: task.state,
                size: 48,
                timerDuration: (task.state == .inProgress && timeTrackingService.activeTimer?.taskId == task.id)
                    ? timeTrackingService.currentDuration
                    : nil,
                onTap: onTriageTap
            )

            // Task content (center)
            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                // Title
                Text(task.title)
                    .font(Theme.Typography.headline)
                    .foregroundColor(Theme.Colors.textPrimary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
                    .strikethrough(task.state == .completed, color: .gray)
                    .opacity(task.state == .completed ? 0.6 : 1.0)
                    .animation(.easeInOut(duration: 0.3), value: task.state)

                // Description (if exists)
                if let description = task.taskDescription, !description.isEmpty {
                    Text(description)
                        .font(Theme.Typography.subheadline)
                        .foregroundColor(Theme.Colors.textSecondary)
                        .lineLimit(2)
                        .strikethrough(task.state == .completed, color: .gray)
                        .opacity(task.state == .completed ? 0.6 : 1.0)
                        .animation(.easeInOut(duration: 0.3), value: task.state)
                }

                // Metadata row
                HStack(spacing: Theme.Spacing.xs) {
                    // Category pill
                    CategoryPillView(category: task.category)

                    // Timer (if in progress)
                    if task.state == .inProgress,
                       let activeTimer = timeTrackingService.activeTimer,
                       activeTimer.taskId == task.id {
                        MinimalistTimerView(duration: timeTrackingService.currentDuration)
                    }
                }
            }

            Spacer()

            // Priority indicator (right)
            PriorityIndicatorView(number: priorityNumber)
        }
        .padding(Theme.Spacing.lg)
        .background(
            RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                .strokeBorder(task.category.color, lineWidth: 2)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(task.title), priority \(priorityNumber)")
    }
}

// MARK: - Supporting Components

/// Subtle category pill tag (no emoji)
struct CategoryPillView: View {
    let category: TaskCategory

    var body: some View {
        Text(category.pillLabel.uppercased())
            .font(Theme.Typography.caption2)
            .fontWeight(.medium)
            .foregroundColor(category.pillTextColor)
            .padding(.horizontal, Theme.Spacing.xs)
            .padding(.vertical, Theme.Spacing.xxs)
            .background(
                Capsule()
                    .fill(category.pillBackgroundColor)
            )
    }
}

/// Minimalist timer display with dot indicator
struct MinimalistTimerView: View {
    let duration: TimeInterval

    var body: some View {
        HStack(spacing: Theme.Spacing.xxs) {
            Circle()
                .fill(Theme.Colors.accent)
                .frame(width: 6, height: 6)

            Text(formattedDuration)
                .font(Theme.Typography.caption1.monospacedDigit())
                .foregroundColor(Theme.Colors.textSecondary)
        }
    }

    private var formattedDuration: String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60

        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }
}

/// Subtle priority number indicator
struct PriorityIndicatorView: View {
    let number: Int

    var body: some View {
        Text("\(number)")
            .font(Theme.Typography.title3)
            .fontWeight(.bold)
            .foregroundColor(Theme.Colors.accent.opacity(0.3))
            .frame(width: 32, height: 32)
    }
}

// MARK: - Preview

#Preview("Focus Task Cards") {
    VStack(spacing: Theme.Spacing.md) {
        FocusTaskCard(
            task: TodoTask(
                title: "Finalize Q3 roadmap presentation",
                taskDescription: "Prepare slides and demo for stakeholder meeting",
                category: .work,
                state: .notStarted,
                isFocus: true,
                priorityOrder: 0,
                userId: "preview"
            ),
            priorityNumber: 1,
            onTriageTap: {},
            timeTrackingService: TimeTrackingService()
        )

        FocusTaskCard(
            task: TodoTask(
                title: "Morning workout",
                taskDescription: "30 min cardio + stretching",
                category: .health,
                state: .inProgress,
                isFocus: true,
                priorityOrder: 1,
                userId: "preview"
            ),
            priorityNumber: 2,
            onTriageTap: {},
            timeTrackingService: TimeTrackingService()
        )

        FocusTaskCard(
            task: TodoTask(
                title: "Email follow-up to client",
                category: .personal,
                state: .completed,
                isFocus: true,
                priorityOrder: 2,
                userId: "preview"
            ),
            priorityNumber: 3,
            onTriageTap: {},
            timeTrackingService: TimeTrackingService()
        )
    }
    .padding()
    .background(Color(white: 0.97))
}
