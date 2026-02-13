//
//  PrioritizationViewModel.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class PrioritizationViewModel: ObservableObject {
    // MARK: - Published Properties

    @Published var allTasks: [TodoTask] = []
    @Published var errorMessage: String?
    @Published var showAlert: Bool = false
    @Published var showUpgradePrompt: Bool = false
    @Published var upgradePromptMessage: String = ""
    @Published var showAddTaskDialog: Bool = false
    @Published var newTaskTitle: String = ""
    @Published var newTaskText: String = ""  // For inline input
    @Published var lastAddedTaskId: UUID? = nil  // Track newly added task for showing input below
    @Published var completedTasks: [TodoTask] = []

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol
    private let monetizationService: MonetizationService
    private var autoSaveTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Constants

    private let autoSaveDelay: TimeInterval = 0.5

    // MARK: - Initialization

    init(taskService: TaskServiceProtocol, monetizationService: MonetizationService) {
        self.taskService = taskService
        self.monetizationService = monetizationService
        setupTaskChangeObserver()
    }

    // MARK: - Public Methods

    func loadTasks() async {
        do {
            let tasks = try await taskService.fetchTasks()

            // Filter to non-completed, non-queued tasks, sorted by priority
            allTasks = tasks
                .filter { $0.state != .completed && !$0.isQueued }
                .sorted { $0.priorityOrder < $1.priorityOrder }

            completedTasks = tasks
                .filter { $0.state == .completed }
                .sorted { $0.completedAt ?? Date.distantPast > $1.completedAt ?? Date.distantPast }

            await setFocusTasksFromCurrentOrder()
        } catch {
            errorMessage = "Failed to load tasks: \(error.localizedDescription)"
            showAlert = true
        }
    }

    func moveTask(from source: IndexSet, to destination: Int) {
        allTasks.move(fromOffsets: source, toOffset: destination)
        scheduleAutoSave()
    }

    func addQuickTask() async {
        guard !newTaskTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Task title cannot be empty"
            showAlert = true
            return
        }

        do {
            let newTask = try await taskService.createTask(
                title: newTaskTitle,
                description: nil,
                category: .work
            )

            // Add to task list
            allTasks.append(newTask)

            await setFocusTasksFromCurrentOrder()

            // Reset input
            newTaskTitle = ""
            showAddTaskDialog = false

            // Save new order
            scheduleAutoSave()
        } catch {
            errorMessage = "Failed to create task: \(error.localizedDescription)"
            showAlert = true
        }
    }

    /// Add task from inline input box
    func addInlineTask() async {
        let trimmedText = newTaskText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedText.isEmpty else { return }

        do {
            let newTask = try await taskService.createTask(
                title: trimmedText,
                description: nil,
                category: .work
            )

            // Add to task list
            allTasks.append(newTask)

            await setFocusTasksFromCurrentOrder()

            // Track last added task for showing input below it
            lastAddedTaskId = newTask.id

            // Reset input
            newTaskText = ""

            // Save new order
            scheduleAutoSave()
        } catch {
            errorMessage = "Failed to create task: \(error.localizedDescription)"
            showAlert = true
        }
    }

    /// Clear the last added task tracking (hide secondary input)
    func clearLastAddedTask() {
        lastAddedTaskId = nil
    }

    /// Delete a task
    func deleteTask(_ task: TodoTask) async {
        do {
            try await taskService.deleteTask(task.id)
            allTasks.removeAll { $0.id == task.id }
            completedTasks.removeAll { $0.id == task.id }
        } catch {
            errorMessage = "Failed to delete task: \(error.localizedDescription)"
            showAlert = true
        }
    }

    // MARK: - Private Methods

    private func scheduleAutoSave() {
        autoSaveTask?.cancel()

        autoSaveTask = Task {
            do {
                try await Task.sleep(nanoseconds: UInt64(autoSaveDelay * 1_000_000_000))
                await savePrioritization()
            } catch {
                // Task was cancelled
            }
        }
    }

    private func setupTaskChangeObserver() {
        NotificationCenter.default.publisher(for: .tasksChanged)
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                guard let self else { return }
                Task {
                    await self.loadTasks()
                }
            }
            .store(in: &cancellables)
    }

    private func savePrioritization() async {
        do {
            // Save priority order for all tasks
            try await taskService.updateTaskPriorities(allTasks.map { $0.id })
            
            // Mark top 5 tasks as focus tasks
            await setFocusTasksFromCurrentOrder()
        } catch {
            errorMessage = "Failed to save: \(error.localizedDescription)"
            showAlert = true
        }
    }

    private func setFocusTasksFromCurrentOrder() async {
        do {
            let focusTaskIds = Array(allTasks.prefix(5).map { $0.id })
            try await taskService.updateFocusTasks(focusTaskIds)
        } catch {
            errorMessage = "Failed to set focus tasks: \(error.localizedDescription)"
            showAlert = true
        }
    }
}
