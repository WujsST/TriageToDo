import SwiftUI

/// Task State enum for demo tasks
enum TaskState: String {
    case notStarted = "⬜"
    case inProgress = "◧"
    case completed = "◼"

    var iconName: String {
        switch self {
        case .notStarted: return "square"
        case .inProgress: return "square.lefthalf.filled"
        case .completed: return "checkmark.square.fill"
        }
    }

    /// Key used for tooltip tracking in OnboardingViewModel
    var tooltipKey: String {
        switch self {
        case .notStarted: return "notStarted"
        case .inProgress: return "inProgress"
        case .completed: return "completed"
        }
    }

    /// Tooltip text for each state
    var tooltipText: String {
        switch self {
        case .notStarted:
            return "This task is waiting. Tap to start working on it."
        case .inProgress:
            return "You're working on this now. Only ONE task can be in progress."
        case .completed:
            return "Task done! Time is automatically tracked."
        }
    }
}

/// Demo task model
struct DemoTask: Identifiable {
    let id = UUID()
    var title: String
    var state: TaskState
}

/// Task 4: Create Interactive Triage Demo (AC: #3, #4) - Updated v2.0
struct TriageDemoView: View {
    @ObservedObject var viewModel: OnboardingViewModel

    // Pre-populated demo tasks
    @State private var demoTasks: [DemoTask] = [
        DemoTask(title: "Review project proposal", state: .notStarted),
        DemoTask(title: "Draft weekly report", state: .inProgress),
        DemoTask(title: "Schedule team meeting", state: .completed)
    ]

    // Tooltip state
    @State private var activeTooltip: String? = nil

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 40)

            Text("Tap to see the magic")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            Text("Only ONE task can be in progress")
                .font(.system(size: 17))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            // White card with tasks
            VStack(spacing: 12) {
                ForEach($demoTasks) { $task in
                    DemoTaskRow(
                        task: $task,
                        onTap: {
                            handleTaskTap(task: $task)
                        },
                        showTooltip: Binding(
                            get: { activeTooltip == task.id.uuidString },
                            set: { isShowing in
                                if !isShowing {
                                    activeTooltip = nil
                                }
                            }
                        )
                    )
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity)
            .background(.ultraThinMaterial)
            .background(Color(.secondarySystemBackground).opacity(0.75))
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.05), radius: 10, y: 4)
            .padding(.horizontal, 24)

            Spacer()

            BlackCTA(title: "Got it", action: viewModel.nextPage)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }
    }

    private func handleTaskTap(task: Binding<DemoTask>) {
        let currentState = task.wrappedValue.state
        let taskId = task.wrappedValue.id.uuidString

        // Show tooltip on first interaction with this state
        let stateKey = currentState.tooltipKey
        if viewModel.shouldShowTooltip(for: stateKey) {
            activeTooltip = taskId
            viewModel.recordTooltipShown(stateKey)
        }

        switch currentState {
        case .notStarted:
            // Starting a task - ensure only one in progress
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                for i in demoTasks.indices {
                    if demoTasks[i].state == .inProgress && demoTasks[i].id != task.wrappedValue.id {
                        demoTasks[i].state = .notStarted
                    }
                }
                task.wrappedValue.state = .inProgress
            }
            HapticFeedback.light()

        case .inProgress:
            // Completion: haptic first, then delayed state change so strikethrough is visible
            HapticFeedback.medium()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                    task.wrappedValue.state = .completed
                }
            }

        case .completed:
            // Cycle back to not started with smooth transition
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                task.wrappedValue.state = .notStarted
            }
        }
    }
}

/// Demo task row with square checkbox
struct DemoTaskRow: View {
    @Binding var task: DemoTask
    let onTap: () -> Void
    @Binding var showTooltip: Bool
    @State private var isPressed: Bool = false
    @State private var showStrikethrough: Bool = false
    @State private var isCompleting: Bool = false

    var body: some View {
        HStack(spacing: 12) {
            // Square checkbox
            Button(action: onTap) {
                SquareCheckbox(state: task.state)
                    .frame(width: 40, height: 40)
            }
            .buttonStyle(.plain)

            // Task title with animated strikethrough
            Text(task.title)
                .font(.subheadline)
                .strikethrough(showStrikethrough || task.state == .completed, color: Color.secondary)
                .foregroundColor((showStrikethrough || task.state == .completed) ? Color.secondary : .primary)

            Spacer()

            // State label
            Text(stateLabel)
                .font(.caption)
                .foregroundColor(stateLabelColor)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(stateLabelColor.opacity(0.1))
                .cornerRadius(4)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color(.secondarySystemBackground))
        .cornerRadius(10)
        .scaleEffect(isPressed ? 0.94 : 1.0)
        .opacity(isPressed ? 0.85 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.75), value: isPressed)
        .animation(.easeInOut(duration: 0.25), value: showStrikethrough)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
        .onChange(of: task.state) { oldState, newState in
            if oldState == .inProgress && newState == .completed {
                showStrikethrough = true
            } else if newState == .notStarted {
                showStrikethrough = false
            }
        }
    }

    private var stateLabel: String {
        switch task.state {
        case .notStarted: return "Not Started"
        case .inProgress: return "In Progress"
        case .completed: return "Done"
        }
    }

    private var stateLabelColor: Color {
        switch task.state {
        case .notStarted: return Color.secondary
        case .inProgress: return Color(hex: "007AFF")
        case .completed: return Color(hex: "34C759")
        }
    }
}



/// Haptic feedback helper
struct HapticFeedback {
    static func light() {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
    }

    static func medium() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
    }
}

// MARK: - Preview
#Preview {
    TriageDemoView(viewModel: OnboardingViewModel(onComplete: {}))
}
