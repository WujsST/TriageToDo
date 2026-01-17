//
//  FocusView.swift
//  2square
//
//  Redesigned by UX Designer Agent on 31/12/2024.
//

import SwiftUI

enum HomeTab {
    case focus
    case brainDump
    case prioritize
}

struct FocusView: View {
    @StateObject private var viewModel: FocusViewModel
    @StateObject private var timeTrackingService = TimeTrackingService()
    @State private var selectedTab: HomeTab = .focus

    init(taskService: TaskServiceProtocol) {
        _viewModel = StateObject(wrappedValue: FocusViewModel(taskService: taskService))
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Main content based on selected tab
                switch selectedTab {
                case .focus:
                    focusContent
                case .brainDump:
                    brainDumpContent
                case .prioritize:
                    prioritizeContent
                }

                // Toggle switch at bottom
                bottomToggle
            }
            .background(Color.white.ignoresSafeArea())
            .navigationBarHidden(selectedTab == .focus)
            .onChange(of: selectedTab) { _, newTab in
                if newTab == .focus {
                    Task {
                        await viewModel.refreshTasks()
                    }
                }
            }
            .sheet(isPresented: $timeTrackingService.needsRecovery) {
                if let entry = timeTrackingService.recoveryEntry,
                   let task = viewModel.focusTasks.first(where: { $0.id == entry.taskId }) {
                    TimerRecoveryView(
                        taskTitle: task.title,
                        elapsedTime: entry.duration,
                        onAccept: {
                            timeTrackingService.acceptRecovery()
                        },
                        onReject: {
                            timeTrackingService.rejectRecovery()
                        }
                    )
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.hidden)
                    .interactiveDismissDisabled()
                }
            }
            .sheet(isPresented: $viewModel.showBatchCompletionModal) {
                FocusBatchCompletionModal(
                    remainingTaskCount: viewModel.remainingTaskCount,
                    onLoadNext: {
                        Task {
                            await viewModel.loadNextBatch()
                        }
                    },
                    onMaybeLater: {
                        viewModel.showBatchCompletionModal = false
                    }
                )
                .presentationDetents([.fraction(0.45)])
                .presentationDragIndicator(.visible)
            }
            .refreshable {
                await viewModel.refreshTasks()
            }
            .task {
                await viewModel.loadFocusTasks()
            }
            .alert("Only One Task at a Time", isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.alertMessage)
            }
        }
    }

    // MARK: - Bottom Toggle Switch

    private var bottomToggle: some View {
        HStack(spacing: 0) {
            Button(action: {
                selectedTab = .focus
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            }) {
                Image(systemName: "checkmark.circle")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(selectedTab == .focus ? .white : .gray)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 25)
                            .fill(selectedTab == .focus ? Color.blue : Color.clear)
                    )
            }

            Button(action: {
                selectedTab = .brainDump
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            }) {
                Image(systemName: "mic.fill")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(selectedTab == .brainDump ? .white : .gray)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 25)
                            .fill(selectedTab == .brainDump ? Color.blue : Color.clear)
                    )
            }

            Button(action: {
                selectedTab = .prioritize
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            }) {
                Image(systemName: "star.fill")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(selectedTab == .prioritize ? .white : .gray)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 25)
                            .fill(selectedTab == .prioritize ? Color.blue : Color.clear)
                    )
            }
        }
        .padding(4)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color(white: 0.95))
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
    }

    // MARK: - Focus Content

    private var focusContent: some View {
        Group {
            if viewModel.isEmpty {
                emptyState
            } else {
                focusTasksScrollView
            }
        }
    }

    // MARK: - Brain Dump Content

    private var brainDumpContent: some View {
        BrainDumpView(taskService: getTaskService())
    }

    // MARK: - Prioritize Content

    private var prioritizeContent: some View {
        PrioritizationView(taskService: getTaskService())
    }

    // MARK: - Focus Tasks ScrollView (Vertically Centered)

    private var focusTasksScrollView: some View {
        GeometryReader { geometry in
            ScrollView(showsIndicators: false) {
                VStack(spacing: Theme.Spacing.md) {
                    // Progress indicator
                    if !viewModel.focusTasks.isEmpty {
                        HStack {
                            Text("\(viewModel.completedCount)/\(viewModel.focusTasks.count) completed")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Spacer()
                        }
                        .padding(.horizontal, 4)
                    }
                    
                    ForEach(Array(viewModel.focusTasks.enumerated()), id: \.element.id) { index, task in
                        NavigationLink {
                            TaskDetailView(task: task, taskService: getTaskService())
                                .onDisappear {
                                    Task {
                                        await viewModel.refreshTasks()
                                    }
                                }
                        } label: {
                            FocusTaskCard(
                                task: task,
                                priorityNumber: index + 1,
                                onTriageTap: {
                                    Task {
                                        await viewModel.toggleTaskState(task)
                                    }
                                },
                                timeTrackingService: timeTrackingService
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                        .contextMenu {
                            Button(role: .destructive) {
                                Task {
                                    await viewModel.deleteTask(task)
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                    
                }
                .padding(.horizontal, Theme.Spacing.md)
                .padding(.vertical, Theme.Spacing.lg)
                .frame(minHeight: geometry.size.height, alignment: .center)
            }
        }
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Spacer()

            // Title
            Text("No Focus Tasks")
                .font(Theme.Typography.title2)
                .fontWeight(.semibold)
                .foregroundColor(Theme.Colors.textPrimary)

            // Description
            Text("Select 1-5 tasks to focus on from the prioritization screen.")
                .font(Theme.Typography.body)
                .foregroundColor(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Theme.Spacing.xxl)

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }

    // Helper to get task service (workaround for dependency injection)
    private func getTaskService() -> TaskServiceProtocol {
        TaskService(
            taskRepository: TaskRepository(),
            authService: AuthService(supabase: SupabaseClientProvider.shared.client)
        )
    }
}

// MARK: - Side Menu View

struct MenuView: View {
    @Environment(\.dismiss) private var dismiss
    let taskService: TaskServiceProtocol
    let timeTrackingService: TimeTrackingService

    var body: some View {
        NavigationView {
            List {
                Section {
                    NavigationLink(destination: StatsView(taskService: taskService, timeTrackingService: timeTrackingService)) {
                        Label("Statistics", systemImage: "chart.bar.fill")
                    }

                    NavigationLink(destination: BrainDumpView(taskService: taskService)) {
                        Label("Brain Dump", systemImage: "brain.head.profile")
                    }

                    NavigationLink(destination: TaskListView(taskService: taskService)) {
                        Label("All Tasks", systemImage: "list.bullet")
                    }
                }
            }
            .navigationTitle("Menu")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Preview

struct FocusView_Previews: PreviewProvider {
    static var previews: some View {
        FocusView(taskService: MockFocusTaskService())
    }
}

// Mock service for previews
class MockFocusTaskService: TaskServiceProtocol {
    func createTask(title: String) async throws {}
    func createTask(title: String, category: String, isFocus: Bool, priorityOrder: Int) async throws -> UUID { UUID() }
    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        TodoTask(title: title, taskDescription: description, category: category, userId: "preview")
    }
    func fetchTasks() async throws -> [TodoTask] {
        [
            TodoTask(title: "High Priority Task", taskDescription: "Most important task", category: .work, isFocus: true, priorityOrder: 0, userId: "preview"),
            TodoTask(title: "Second Priority", category: .personal, isFocus: true, priorityOrder: 1, userId: "preview"),
            TodoTask(title: "Third Priority", taskDescription: "Still important", category: .health, isFocus: true, priorityOrder: 2, userId: "preview")
        ]
    }
    func fetchQueuedTasks() async throws -> [TodoTask] { [] }
    func updateTask(_ taskId: UUID, title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        TodoTask(id: taskId, title: title, taskDescription: description, category: category, userId: "preview")
    }
    func updateTaskState(_ taskId: UUID, newState: TodoTaskState) async throws -> TodoTask {
        TodoTask(id: taskId, title: "Sample Task", category: .work, state: newState, userId: "preview")
    }
    func promoteTask(_ taskId: UUID) async throws -> TodoTask {
        TodoTask(id: taskId, title: "Promoted Task", category: .work, userId: "preview")
    }
    func deleteTask(_ taskId: UUID) async throws {}
    func updateFocusTasks(_ taskIds: [UUID]) async throws {}
    func updateTaskPriorities(_ taskIds: [UUID]) async throws {}
}
