//
//  FocusView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct FocusView: View {
    @StateObject private var viewModel: FocusViewModel
    @StateObject private var timeTrackingService = TimeTrackingService()

    init(taskService: TaskServiceProtocol) {
        _viewModel = StateObject(wrappedValue: FocusViewModel(taskService: taskService))
    }

    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isEmpty {
                    emptyState
                } else {
                    focusTaskList
                }

                // Error message overlay
                if let errorMessage = viewModel.errorMessage {
                    VStack {
                        Spacer()
                        Text(errorMessage)
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(8)
                            .padding()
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
            .navigationTitle("Focus")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    HStack(spacing: 16) {
                        NavigationLink(destination: StatsView(taskService: getTaskService(), timeTrackingService: timeTrackingService)) {
                            Image(systemName: "chart.bar.fill")
                                .font(.title3)
                        }

                        NavigationLink(destination: BrainDumpView(taskService: getTaskService())) {
                            Image(systemName: "brain.head.profile")
                                .font(.title3)
                        }
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 16) {
                        NavigationLink(destination: PrioritizationView(taskService: getTaskService())) {
                            Image(systemName: "star.circle.fill")
                                .font(.title3)
                        }

                        NavigationLink(destination: TaskListView(taskService: getTaskService())) {
                            Image(systemName: "list.bullet")
                                .font(.title3)
                        }
                    }
                }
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

    private var focusTaskList: some View {
        List {
            ForEach(Array(viewModel.focusTasks.enumerated()), id: \.element.id) { index, task in
                NavigationLink {
                    TaskDetailView(task: task, taskService: getTaskService())
                        .onDisappear {
                            Task {
                                await viewModel.refreshTasks()
                            }
                        }
                } label: {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            // Priority badge
                            Circle()
                                .fill(Color.blue)
                                .frame(width: 32, height: 32)
                                .overlay(
                                    Text("\(index + 1)")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                )

                            VStack(alignment: .leading, spacing: 4) {
                                Text(task.title)
                                    .font(.headline)

                                if let description = task.taskDescription {
                                    Text(description)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                        .lineLimit(2)
                                }

                                HStack {
                                    Text(task.category.icon)
                                    Text(task.category.rawValue)
                                        .font(.caption)
                                        .foregroundColor(.secondary)

                                    Spacer()

                                    if task.state == .inProgress,
                                       let activeTimer = timeTrackingService.activeTimer,
                                       activeTimer.taskId == task.id {
                                        TimerDisplayView(duration: timeTrackingService.currentDuration, compact: true)
                                    }
                                }
                            }

                            Spacer()

                            // Triage checkbox
                            Button(action: {
                                Task {
                                    await viewModel.toggleTaskState(task)
                                }
                            }) {
                                Text(task.state.rawValue)
                                    .font(.system(size: 32))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 8)
                }
                .listRowInsets(EdgeInsets(top: 4, leading: 12, bottom: 4, trailing: 12))
                .listRowSeparator(.hidden)
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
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
        .listStyle(.plain)
    }

    private var emptyState: some View {
        VStack(spacing: 20) {
            Image(systemName: "star.circle")
                .font(.system(size: 80))
                .foregroundColor(.gray)

            Text("No Focus Tasks")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Select 1-5 tasks to focus on from the prioritization screen.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)

            NavigationLink(destination: PrioritizationView(taskService: getTaskService())) {
                Text("Select Focus Tasks")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding(.top, 20)
        }
    }

    // Helper to get task service (workaround for dependency injection)
    private func getTaskService() -> TaskServiceProtocol {
        TaskService(
            taskRepository: TaskRepository(),
            authService: AuthService(supabase: SupabaseClientProvider.shared.client)
        )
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
}
