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
    @Published var showLoadBanner: Bool = false
    @Published var remainingTaskCount: Int = 0
    @Published var hasBatchLoaded: Bool = false
    @Published private(set) var batchTotalCount: Int = 0
    @Published private(set) var batchCompletedCount: Int = 0
    @Published private(set) var isBatchLocked: Bool = false

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol
    
    // MARK: - Private State
    private var currentBatchIds: Set<UUID> = []
    private let batchSize = 5
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Computed Properties

    var isEmpty: Bool {
        focusTasks.isEmpty
    }
    
    var completedCount: Int {
        batchCompletedCount
    }
    
    var activeCount: Int {
        focusTasks.count
    }

    // MARK: - Initialization

    init(taskService: TaskServiceProtocol) {
        self.taskService = taskService
        setupTaskChangeObserver()
    }

    // MARK: - Public Methods

    /// Fetches task counts and updates current batch state (does NOT auto-load new batches)
    func refreshState() async {
        do {
            let allTasks = try await taskService.fetchTasks()
            
            let availableTasks = allTasks
                .filter { !$0.isQueued }
                .sorted { $0.priorityOrder < $1.priorityOrder }
            let pendingTasks = availableTasks.filter { $0.state != .completed }

            // Clean up stale IDs from currentBatchIds (tasks that were deleted)
            let existingTaskIds = Set(availableTasks.map { $0.id })
            currentBatchIds = currentBatchIds.intersection(existingTaskIds)

            if isBatchLocked && !currentBatchIds.isEmpty {
                let batchTasks = availableTasks.filter { currentBatchIds.contains($0.id) }
                    .sorted { $0.priorityOrder < $1.priorityOrder }
                let activeBatchTasks = batchTasks.filter { $0.state != .completed }
                let completedInBatch = batchTasks.filter { $0.state == .completed }.count

                focusTasks = activeBatchTasks
                batchTotalCount = batchTasks.count
                batchCompletedCount = completedInBatch
                hasBatchLoaded = batchTotalCount > 0
                showLoadBanner = false

                if activeBatchTasks.isEmpty {
                    isBatchLocked = false
                    currentBatchIds.removeAll()
                    remainingTaskCount = pendingTasks.count

                    if !pendingTasks.isEmpty {
                        refillBatch(from: pendingTasks)
                    }
                    return
                }

                remainingTaskCount = pendingTasks.filter { !currentBatchIds.contains($0.id) }.count
                return
            }

            isBatchLocked = false
            currentBatchIds.removeAll()

            if pendingTasks.isEmpty {
                focusTasks = []
                batchTotalCount = 0
                batchCompletedCount = 0
                hasBatchLoaded = false
                remainingTaskCount = 0
                showLoadBanner = false
                return
            }

            refillBatch(from: pendingTasks)
            
        } catch {
            errorMessage = "Failed to load focus tasks: \(error.localizedDescription)"
            showAlert = true
        }
    }
    
    /// Loads a new batch of up to 5 tasks (called when user taps "Load Tasks" button)
    func loadBatch() async {
        do {
            let allTasks = try await taskService.fetchTasks()
            
            let availableTasks = allTasks
                .filter { !$0.isQueued }
                .sorted { $0.priorityOrder < $1.priorityOrder }
            let pendingTasks = availableTasks.filter { $0.state != .completed }

            isBatchLocked = false
            currentBatchIds.removeAll()

            if pendingTasks.isEmpty {
                focusTasks = []
                batchTotalCount = 0
                batchCompletedCount = 0
                hasBatchLoaded = false
                remainingTaskCount = 0
                showLoadBanner = false
                return
            }

            refillBatch(from: pendingTasks)
            
        } catch {
            errorMessage = "Failed to load tasks: \(error.localizedDescription)"
            showAlert = true
        }
    }
    
    func refreshTasks() async {
        await refreshState()
    }

    func toggleTaskState(_ task: TodoTask) async {
        do {
            let newState = task.state.next()
            _ = try await taskService.updateTaskState(task.id, newState: newState)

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

    private func setupTaskChangeObserver() {
        NotificationCenter.default.publisher(for: .tasksChanged)
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                guard let self else { return }
                Task {
                    await self.refreshState()
                }
            }
            .store(in: &cancellables)
    }

    private func refillBatch(from pendingTasks: [TodoTask]) {
        let batchSeed = Array(pendingTasks.prefix(batchSize))
        currentBatchIds = Set(batchSeed.map { $0.id })
        focusTasks = batchSeed
        batchTotalCount = batchSeed.count
        batchCompletedCount = 0
        hasBatchLoaded = !batchSeed.isEmpty
        isBatchLocked = batchSeed.count == batchSize
        remainingTaskCount = pendingTasks.filter { !currentBatchIds.contains($0.id) }.count
        showLoadBanner = false
    }
}
