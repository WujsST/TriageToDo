//
//  QueueView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct QueueView: View {
    @StateObject private var viewModel: QueueViewModel

    init(taskService: TaskServiceProtocol) {
        _viewModel = StateObject(wrappedValue: QueueViewModel(taskService: taskService))
    }

    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isEmpty {
                    emptyStateView
                } else {
                    queueList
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
            .navigationTitle("Queued Tasks (\(viewModel.queueCount))")
            .refreshable {
                await viewModel.refreshTasks()
            }
            .task {
                await viewModel.fetchQueuedTasks()
            }
            .alert("Active Task Limit Reached", isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.alertMessage)
            }
        }
    }

    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.circle")
                .font(.system(size: 64))
                .foregroundColor(.green)

            Text("No Queued Tasks")
                .font(.title2)
                .fontWeight(.semibold)

            Text("All your tasks are active!")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }

    private var queueList: some View {
        List {
            ForEach(viewModel.queuedTasks) { task in
                queuedTaskRow(task: task)
                    .listRowInsets(EdgeInsets(top: 8, leading: 12, bottom: 8, trailing: 12))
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
                    .swipeActions(edge: .leading, allowsFullSwipe: false) {
                        Button {
                            Task {
                                await viewModel.promoteTask(task)
                            }
                        } label: {
                            Label("Activate", systemImage: "arrow.up.circle.fill")
                        }
                        .tint(.blue)
                    }
            }
        }
        .listStyle(.plain)
    }

    private func queuedTaskRow(task: TodoTask) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "hourglass")
                    .foregroundColor(.orange)
                    .font(.title3)

                VStack(alignment: .leading, spacing: 4) {
                    Text(task.title)
                        .font(.body)
                        .fontWeight(.medium)

                    if let description = task.taskDescription, !description.isEmpty {
                        Text(description)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .lineLimit(2)
                    }

                    HStack(spacing: 12) {
                        Label(task.category.rawValue, systemImage: "folder")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        Text(task.formattedCreatedDate)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                Button {
                    Task {
                        await viewModel.promoteTask(task)
                    }
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                        .foregroundColor(.blue)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Preview

struct QueueView_Previews: PreviewProvider {
    static var previews: some View {
        QueueView(taskService: MockQueueTaskService())
    }
}

// Mock service for previews
class MockQueueTaskService: TaskServiceProtocol {
    func createTask(title: String) async throws {}
    func createTask(title: String, category: String, isFocus: Bool, priorityOrder: Int) async throws -> UUID { UUID() }
    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        TodoTask(title: title, taskDescription: description, category: category, userId: "preview")
    }
    func fetchTasks() async throws -> [TodoTask] { [] }
    func fetchQueuedTasks() async throws -> [TodoTask] {
        [
            TodoTask(title: "Queued Task 1", taskDescription: "First queued task", category: .work, isQueued: true, userId: "preview"),
            TodoTask(title: "Queued Task 2", category: .personal, isQueued: true, userId: "preview")
        ]
    }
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
