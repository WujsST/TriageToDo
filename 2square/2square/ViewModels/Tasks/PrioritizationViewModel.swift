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

    @Published var availableTasks: [TodoTask] = []
    @Published var selectedTasks: [TodoTask] = []
    @Published var errorMessage: String?
    @Published var showAlert: Bool = false

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol

    // MARK: - Constants

    private let minFocusTasks = 1
    private let maxFocusTasks = 5

    // MARK: - Computed Properties

    var canProceed: Bool {
        selectedTasks.count >= minFocusTasks && selectedTasks.count <= maxFocusTasks
    }

    var selectionCountText: String {
        "\(selectedTasks.count) / \(maxFocusTasks) selected"
    }

    var canSelectMore: Bool {
        selectedTasks.count < maxFocusTasks
    }

    // MARK: - Initialization

    init(taskService: TaskServiceProtocol) {
        self.taskService = taskService
    }

    // MARK: - Public Methods

    func loadTasks() async {
        do {
            let allTasks = try await taskService.fetchTasks()

            // Filter to non-completed, non-queued tasks
            availableTasks = allTasks.filter { task in
                task.state != .completed && !task.isQueued
            }

            // Pre-select already focused tasks
            selectedTasks = availableTasks.filter { $0.isFocus }
                .sorted { $0.priorityOrder < $1.priorityOrder }
        } catch {
            errorMessage = "Failed to load tasks: \(error.localizedDescription)"
            showAlert = true
        }
    }

    func toggleTaskSelection(_ task: TodoTask) {
        if let index = selectedTasks.firstIndex(where: { $0.id == task.id }) {
            // Deselect
            selectedTasks.remove(at: index)
        } else {
            // Select if not at max
            guard canSelectMore else {
                errorMessage = "You can only select up to \(maxFocusTasks) focus tasks."
                showAlert = true
                return
            }
            selectedTasks.append(task)
        }
    }

    func isTaskSelected(_ task: TodoTask) -> Bool {
        selectedTasks.contains(where: { $0.id == task.id })
    }

    func moveTask(from source: IndexSet, to destination: Int) {
        selectedTasks.move(fromOffsets: source, toOffset: destination)
    }

    func savePrioritization() async -> Bool {
        guard canProceed else {
            errorMessage = "Please select between \(minFocusTasks) and \(maxFocusTasks) tasks."
            showAlert = true
            return false
        }

        do {
            // Update focus tasks with priority order
            let taskIds = selectedTasks.map { $0.id }
            try await taskService.updateFocusTasks(taskIds)
            return true
        } catch {
            errorMessage = "Failed to save prioritization: \(error.localizedDescription)"
            showAlert = true
            return false
        }
    }
}
