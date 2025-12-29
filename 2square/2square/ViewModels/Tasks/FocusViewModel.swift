//
//  FocusViewModel.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation
import Combine

@MainActor
class FocusViewModel: ObservableObject {
    // MARK: - Published Properties

    @Published var focusTasks: [TodoTask] = []
    @Published var errorMessage: String?
    @Published var showAlert: Bool = false
    @Published var alertMessage: String = ""

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol

    // MARK: - Computed Properties

    var isEmpty: Bool {
        focusTasks.isEmpty
    }

    // MARK: - Initialization

    init(taskService: TaskServiceProtocol) {
        self.taskService = taskService
    }

    // MARK: - Public Methods

    func loadFocusTasks() async {
        do {
            let allTasks = try await taskService.fetchTasks()

            // Filter to focus tasks only, sorted by priority order
            focusTasks = allTasks
                .filter { $0.isFocus && $0.state != .completed }
                .sorted { $0.priorityOrder < $1.priorityOrder }
        } catch {
            errorMessage = "Failed to load focus tasks: \(error.localizedDescription)"
            showAlert = true
        }
    }

    func refreshTasks() async {
        await loadFocusTasks()
    }

    func toggleTaskState(_ task: TodoTask) async {
        do {
            let newState = task.state.next()
            _ = try await taskService.updateTaskState(task.id, newState: newState)

            // Refresh tasks to update UI
            await refreshTasks()
        } catch let error as TaskServiceError {
            if case .multipleInProgressTasks(let currentTaskTitle) = error {
                alertMessage = "Only ONE task can be in progress at a time. Complete or pause '\(currentTaskTitle)' first."
                showAlert = true
            } else {
                errorMessage = error.localizedDescription
                showAlert = true
            }
        } catch {
            errorMessage = "Failed to update task: \(error.localizedDescription)"
            showAlert = true
        }
    }

    func deleteTask(_ task: TodoTask) async {
        do {
            try await taskService.deleteTask(task.id)
            await refreshTasks()
        } catch {
            errorMessage = "Failed to delete task: \(error.localizedDescription)"
            showAlert = true
        }
    }
}
