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

/// Task 4: Create Interactive Triage Demo (AC: #3, #4)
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
        VStack(spacing: 20) {
            Text("Try the Triage System")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)

            Text("Try tapping the checkboxes to see how Triage works")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            // Demo task list
            VStack(spacing: 16) {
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

    private func handleTaskTap(task: Binding<DemoTask>) {
        let currentState = task.wrappedValue.state
        let taskId = task.wrappedValue.id.uuidString

        // Show tooltip on first interaction with this state
        let stateKey = currentState.tooltipKey
        if viewModel.shouldShowTooltip(for: stateKey) {
            activeTooltip = taskId
            viewModel.recordTooltipShown(stateKey)
        }

        // Cycle through states with single-task-in-progress rule
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            switch currentState {
            case .notStarted:
                // Starting a task - ensure only one in progress
                for i in demoTasks.indices {
                    if demoTasks[i].state == .inProgress && demoTasks[i].id != task.wrappedValue.id {
                        demoTasks[i].state = .notStarted
                    }
                }
                task.wrappedValue.state = .inProgress
                // Light haptic feedback
                HapticFeedback.light()

            case .inProgress:
                task.wrappedValue.state = .completed
                // Medium haptic feedback
                HapticFeedback.medium()

            case .completed:
                // Cycle back to not started
                task.wrappedValue.state = .notStarted
            }
        }
    }
}

/// Demo task row with Triage checkbox
struct DemoTaskRow: View {
    @Binding var task: DemoTask
    let onTap: () -> Void
    @Binding var showTooltip: Bool

    var body: some View {
        HStack(spacing: 15) {
            // Triage checkbox
            Button(action: onTap) {
                ZStack {
                    Image(systemName: task.state.iconName)
                        .font(.title2)
                        .foregroundColor(task.state == .completed ? .green : .blue)
                        .frame(width: 40, height: 40)

                    // Tooltip overlay
                    if showTooltip {
                        VStack {
                            Spacer()
                            TooltipView(text: task.state.tooltipText, isShowing: $showTooltip)
                                .offset(y: -50)
                        }
                    }
                }
            }
            .buttonStyle(.plain)

            // Task title
            Text(task.title)
                .font(.body)
                .strikethrough(task.state == .completed, color: .secondary)
                .foregroundColor(task.state == .completed ? .secondary : .primary)

            Spacer()
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(10)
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
