//
//  TaskListView.swift
//  2square
//
//  Created by AI Dev Agent on 27/12/2025.
//

import SwiftUI

struct TaskListView: View {
    @StateObject private var viewModel: TaskListViewModel
    @StateObject private var timeTrackingService = TimeTrackingService()
    @State private var showingCreateTask = false
    @State private var showingQueue = false
    @State private var showingBrainDump = false

    init(taskService: TaskServiceProtocol) {
        _viewModel = StateObject(wrappedValue: TaskListViewModel(taskService: taskService))
    }

    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isEmpty {
                    EmptyStateView()
                } else {
                    taskList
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
                   let task = viewModel.tasks.first(where: { $0.id == entry.taskId }) {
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
            .navigationTitle("Tasks")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    HStack(spacing: 16) {
                        NavigationLink(destination: StatsView(taskService: viewModel.taskService, timeTrackingService: timeTrackingService)) {
                            Image(systemName: "chart.bar.fill")
                                .font(.title3)
                        }

                        Button(action: {
                            showingQueue = true
                        }) {
                            Image(systemName: "list.bullet.clipboard")
                                .font(.title3)
                        }

                        Button(action: {
                            showingBrainDump = true
                        }) {
                            Image(systemName: "brain.head.profile")
                                .font(.title3)
                        }
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 16) {
                        NavigationLink(destination: PrioritizationView(taskService: viewModel.taskService)) {
                            Image(systemName: "star.circle.fill")
                                .font(.title3)
                        }

                        Button(action: {
                            showingCreateTask = true
                        }) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                        }
                    }
                }
            }
            .sheet(isPresented: $showingCreateTask) {
                CreateTaskView(taskService: viewModel.taskService)
            }
            .sheet(isPresented: $showingQueue) {
                QueueView(taskService: viewModel.taskService)
            }
            .sheet(isPresented: $showingBrainDump) {
                BrainDumpView(taskService: viewModel.taskService)
            }
            .refreshable {
                await viewModel.refreshTasks()
            }
            .task {
                await viewModel.fetchTasks()
            }
            .onChange(of: showingCreateTask) { _, isShowing in
                // Refresh task list when sheet is dismissed
                if !isShowing {
                    Task {
                        await viewModel.refreshTasks()
                    }
                }
            }
            .onChange(of: showingQueue) { _, isShowing in
                // Refresh task list when queue is dismissed
                if !isShowing {
                    Task {
                        await viewModel.refreshTasks()
                    }
                }
            }
            .onChange(of: showingBrainDump) { _, isShowing in
                // Refresh task list when brain dump is dismissed
                if !isShowing {
                    Task {
                        await viewModel.refreshTasks()
                    }
                }
            }
            .alert("Only One Task at a Time", isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.alertMessage)
            }
        }
    }

    private var taskList: some View {
        List {
            ForEach(TaskCategory.allCases, id: \.self) { category in
                if viewModel.hasTasksInCategory(category) {
                    Section {
                        ForEach(viewModel.tasksForCategory(category)) { task in
                            NavigationLink {
                                TaskDetailView(task: task, taskService: viewModel.taskService)
                                    .onDisappear {
                                        Task {
                                            await viewModel.refreshTasks()
                                        }
                                    }
                            } label: {
                                TaskRowView(
                                    task: task,
                                    onCheckboxTap: {
                                        Task {
                                            await viewModel.toggleTaskState(task)
                                        }
                                    },
                                    timeTrackingService: timeTrackingService
                                )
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
                    } header: {
                        HStack {
                            Text(category.icon)
                            Text(category.rawValue)
                                .font(.headline)
                            Text("(\(viewModel.taskCountForCategory(category)))")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

// MARK: - Private Extension

private extension TaskListViewModel {
    var taskService: TaskServiceProtocol {
        // Expose taskService for CreateTaskView
        // This is a workaround since we can't directly access private properties
        // In production, consider dependency injection container
        TaskService(
            taskRepository: TaskRepository(),
            authService: AuthService(supabase: SupabaseClientProvider.shared.client)
        )
    }
}

// MARK: - Preview

struct TaskListView_Previews: PreviewProvider {
    static var previews: some View {
        TaskListView(
            taskService: MockTaskService()
        )
    }
}

// Mock service for previews
class MockTaskService: TaskServiceProtocol {
    func createTask(title: String) async throws {}
    func createTask(title: String, category: String, isFocus: Bool, priorityOrder: Int) async throws -> UUID { UUID() }
    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        TodoTask(title: title, taskDescription: description, category: category, userId: "preview")
    }
    func fetchTasks() async throws -> [TodoTask] {
        TodoTask.samples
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
