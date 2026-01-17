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
    @Published var showBatchCompletionModal: Bool = false
    @Published var remainingTaskCount: Int = 0

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol
    
    // MARK: - Private State
    private var currentBatchIds: Set<UUID> = []
    private var hasShownCompletionModalForCurrentBatch = false
    private let batchSize = 5

    // MARK: - Computed Properties

    var isEmpty: Bool {
        focusTasks.isEmpty
    }
    
    var completedCount: Int {
        focusTasks.filter { $0.state == .completed }.count
    }
    
    var activeCount: Int {
        focusTasks.filter { $0.state != .completed }.count
    }

    // MARK: - Initialization

    init(taskService: TaskServiceProtocol) {
        self.taskService = taskService
    }

    // MARK: - Public Methods

    func loadFocusTasks() async {
        do {
            let allTasks = try await taskService.fetchTasks()
            
            let availableTasks = allTasks
                .filter { $0.state != .completed && !$0.isQueued }
                .sorted { $0.priorityOrder < $1.priorityOrder }
            
            if currentBatchIds.isEmpty {
                let batch = Array(availableTasks.prefix(batchSize))
                currentBatchIds = Set(batch.map { $0.id })
                focusTasks = batch
            } else {
                let batchTasks = allTasks.filter { currentBatchIds.contains($0.id) }
                    .sorted { $0.priorityOrder < $1.priorityOrder }
                focusTasks = batchTasks
            }
            
            let remainingTasks = availableTasks.filter { !currentBatchIds.contains($0.id) }
            remainingTaskCount = remainingTasks.count
            
            let allCompleted = !focusTasks.isEmpty && focusTasks.allSatisfy { $0.state == .completed }
            let shouldShowModal = allCompleted && remainingTaskCount > 0
            
            if shouldShowModal {
                if !hasShownCompletionModalForCurrentBatch {
                    showBatchCompletionModal = true
                    hasShownCompletionModalForCurrentBatch = true
                }
            } else {
                showBatchCompletionModal = false
                if !allCompleted {
                    hasShownCompletionModalForCurrentBatch = false
                }
            }
            
        } catch {
            errorMessage = "Failed to load focus tasks: \(error.localizedDescription)"
            showAlert = true
        }
    }
    
    func loadNextBatch() async {
        // Clear current batch and load next 5 tasks
        currentBatchIds.removeAll()
        hasShownCompletionModalForCurrentBatch = false
        showBatchCompletionModal = false
        remainingTaskCount = 0
        await loadFocusTasks()
    }

    func refreshTasks() async {
        await loadFocusTasks()
    }

    func toggleTaskState(_ task: TodoTask) async {
        do {
            let newState = task.state.next()
            _ = try await taskService.updateTaskState(task.id, newState: newState)

            // Refresh to update UI - but keep same batch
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
            // Remove from current batch
            currentBatchIds.remove(task.id)
            await refreshTasks()
        } catch {
            errorMessage = "Failed to delete task: \(error.localizedDescription)"
            showAlert = true
        }
    }
}
