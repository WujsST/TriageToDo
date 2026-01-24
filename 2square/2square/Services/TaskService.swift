import Foundation

class TaskService: TaskServiceProtocol {
    private let taskRepository: TaskRepository
    private let authService: AuthServiceProtocol
    private let timeTrackingService: TimeTrackingService

    init(taskRepository: TaskRepository, authService: AuthServiceProtocol, timeTrackingService: TimeTrackingService? = nil) {
        self.taskRepository = taskRepository
        self.authService = authService
        self.timeTrackingService = timeTrackingService ?? TimeTrackingService()

        // Run migration on first init to fix any legacy tasks
        taskRepository.migrateAllTasks()
    }

    func createTask(title: String) async throws {
        // Legacy method - kept for backwards compatibility
        taskRepository.createTask(
            id: UUID(),
            title: title,
            task_description: nil,
            created_at: Date(),
            is_focus: false,
            priority_order: 0,
            is_queued: false,
            state: "⬜"
        )
        notifyTasksChanged()
    }

    func createTask(title: String, category: String, isFocus: Bool, priorityOrder: Int) async throws -> UUID {
        // Legacy method - used by quiz
        let taskId = UUID()
        taskRepository.createTask(
            id: taskId,
            title: title,
            task_description: nil,
            created_at: Date(),
            is_focus: isFocus,
            priority_order: Int16(priorityOrder),
            is_queued: false,
            state: "⬜"
        )
        notifyTasksChanged()
        return taskId
    }

    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Check active task count to determine if task should be queued
        let activeTaskCount = taskRepository.countActiveTasksForUser(userId: currentUser.id.uuidString)
        let shouldQueue = activeTaskCount >= AppConstants.maxActiveTasks
        let nextPriorityOrder = taskRepository.maxPriorityOrderForUser(userId: currentUser.id.uuidString) + 1

        // Create task in repository
        let taskEntity = taskRepository.createTask(
            id: UUID(),
            title: title,
            description: description,
            category: category.rawValue,
            state: TodoTaskState.notStarted.rawValue,
            isFocus: false,
            priorityOrder: nextPriorityOrder,
            isQueued: shouldQueue,
            userId: currentUser.id.uuidString
        )

        // Convert to TodoTask model
        let task = taskEntityToTask(taskEntity)
        notifyTasksChanged()
        return task
    }

    func fetchTasks() async throws -> [TodoTask] {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Fetch tasks for user
        let taskEntities = taskRepository.getTasksForUser(userId: currentUser.id.uuidString)

        // Convert to TodoTask models
        return taskEntities.map { taskEntityToTask($0) }
    }

    func updateTask(_ taskId: UUID, title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Fetch the task
        guard let taskEntity = taskRepository.getTaskById(taskId) else {
            throw TaskServiceError.taskNotFound
        }

        // Verify ownership
        guard taskEntity.user_id == currentUser.id.uuidString else {
            throw TaskServiceError.unauthorized
        }

        // Validate input
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw TaskServiceError.invalidInput("Title cannot be empty")
        }
        guard title.count >= 3 && title.count <= 200 else {
            throw TaskServiceError.invalidInput("Title must be between 3 and 200 characters")
        }
        if let desc = description, desc.count > 1000 {
            throw TaskServiceError.invalidInput("Description cannot exceed 1000 characters")
        }

        // Update task entity
        taskEntity.title = title
        taskEntity.task_description = description
        taskEntity.category = category.rawValue

        // Save changes
        try taskRepository.updateTask(taskEntity)

        // Return updated task
        let updatedTask = taskEntityToTask(taskEntity)
        notifyTasksChanged()
        return updatedTask
    }

    func updateTaskState(_ taskId: UUID, newState: TodoTaskState) async throws -> TodoTask {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Fetch the task
        guard let taskEntity = taskRepository.getTaskById(taskId) else {
            throw TaskServiceError.taskNotFound
        }

        // Verify ownership
        guard taskEntity.user_id == currentUser.id.uuidString else {
            throw TaskServiceError.unauthorized
        }

        // Get current state for timer logic
        let previousState = TodoTaskState(rawValue: taskEntity.state ?? "not_started") ?? .notStarted

        // Enforce single in-progress task rule
        if newState == .inProgress {
            // Check if another task is already in progress (excluding current task)
            if let existingInProgressTask = taskRepository.getInProgressTaskForUser(
                userId: currentUser.id.uuidString,
                excludingTaskId: taskId
            ) {
                throw TaskServiceError.multipleInProgressTasks(
                    currentTaskTitle: existingInProgressTask.title ?? "Untitled"
                )
            }
        }

        // Handle timer transitions
        await handleTimerTransition(
            taskId: taskId,
            from: previousState,
            to: newState
        )

        // Update task state
        taskEntity.state = newState.rawValue

        // Set completed_at timestamp when completing
        if newState == .completed && taskEntity.completed_at == nil {
            taskEntity.completed_at = Date()
        }

        // Clear completed_at if moving back from completed
        if newState != .completed && taskEntity.completed_at != nil {
            taskEntity.completed_at = Date.distantPast
        }

        // Save changes
        try taskRepository.updateTask(taskEntity)

        // Return updated task
        let updatedTask = taskEntityToTask(taskEntity)
        notifyTasksChanged()
        return updatedTask
    }

    func deleteTask(_ taskId: UUID) async throws {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Fetch the task
        guard let taskEntity = taskRepository.getTaskById(taskId) else {
            throw TaskServiceError.taskNotFound
        }

        // Verify ownership
        guard taskEntity.user_id == currentUser.id.uuidString else {
            throw TaskServiceError.unauthorized
        }

        // Delete task (cascade delete will handle time entries)
        try taskRepository.deleteTask(taskEntity)
        notifyTasksChanged()
    }

    func fetchQueuedTasks() async throws -> [TodoTask] {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Fetch queued tasks for user
        let queuedTaskEntities = taskRepository.getQueuedTasksForUser(userId: currentUser.id.uuidString)

        // Convert to TodoTask models
        return queuedTaskEntities.map { taskEntityToTask($0) }
    }

    func promoteTask(_ taskId: UUID) async throws -> TodoTask {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Fetch the task
        guard let taskEntity = taskRepository.getTaskById(taskId) else {
            throw TaskServiceError.taskNotFound
        }

        // Verify ownership
        guard taskEntity.user_id == currentUser.id.uuidString else {
            throw TaskServiceError.unauthorized
        }

        // Verify task is queued
        guard taskEntity.is_queued else {
            throw TaskServiceError.invalidInput("Task is not in the queue.")
        }

        // Check active task count
        let activeTaskCount = taskRepository.countActiveTasksForUser(userId: currentUser.id.uuidString)
        guard activeTaskCount < AppConstants.maxActiveTasks else {
            throw TaskServiceError.activeTaskLimitReached
        }

        // Promote task (unqueue it)
        taskEntity.is_queued = false

        // Save changes
        try taskRepository.updateTask(taskEntity)

        // Return updated task
        let updatedTask = taskEntityToTask(taskEntity)
        notifyTasksChanged()
        return updatedTask
    }

    func updateFocusTasks(_ taskIds: [UUID]) async throws {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Clear all existing focus flags for user
        try taskRepository.clearAllFocusFlags(userId: currentUser.id.uuidString)

        // Set focus on selected tasks with priority order
        for (index, taskId) in taskIds.enumerated() {
            try taskRepository.updateFocusStatus(
                taskId: taskId,
                isFocus: true,
                priorityOrder: Int16(index)
            )
        }
    }

    func updateTaskPriorities(_ taskIds: [UUID]) async throws {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Update priority order for all tasks
        for (index, taskId) in taskIds.enumerated() {
            try taskRepository.updatePriorityOrder(
                taskId: taskId,
                priorityOrder: Int16(index),
                userId: currentUser.id.uuidString
            )
        }
    }

    // MARK: - Private Helpers

    private func taskEntityToTask(_ entity: TaskEntity) -> TodoTask {
        TodoTask(
            id: entity.id ?? UUID(),
            title: entity.title ?? "",
            taskDescription: entity.task_description,
            category: TaskCategory(rawValue: entity.category ?? "Work") ?? .work,
            state: TodoTaskState(rawValue: entity.state ?? "not_started") ?? .notStarted,
            isFocus: entity.is_focus,
            priorityOrder: Int(entity.priority_order),
            isQueued: entity.is_queued,
            createdAt: entity.created_at ?? Date(),
            updatedAt: entity.updated_at,
            completedAt: entity.completed_at,
            userId: entity.user_id ?? ""
        )
    }

    private func handleTimerTransition(taskId: UUID, from previousState: TodoTaskState, to newState: TodoTaskState) async {
        // ⬜ → ◧: Start timer
        if previousState == .notStarted && newState == .inProgress {
            await MainActor.run {
                timeTrackingService.startTimer(for: taskId)
            }
        }

        // ◧ → ◼: Stop timer and save entry
        if previousState == .inProgress && newState == .completed {
            if let completedEntry = await MainActor.run(body: {
                timeTrackingService.stopTimer()
            }) {
                await MainActor.run {
                    timeTrackingService.saveCompletedEntry(completedEntry)
                }
            }
        }

        // ◧ → ⬜: Stop timer without saving (user aborted)
        if previousState == .inProgress && newState == .notStarted {
            _ = await MainActor.run {
                timeTrackingService.stopTimer()
            }
        }
    }

    private func notifyTasksChanged() {
        DispatchQueue.main.async {
            NotificationCenter.default.post(name: .tasksChanged, object: nil)
        }
    }
}

// MARK: - Task Service Errors

enum TaskServiceError: LocalizedError {
    case authenticationRequired
    case taskNotFound
    case unauthorized
    case invalidInput(String)
    case multipleInProgressTasks(currentTaskTitle: String)
    case activeTaskLimitReached

    var errorDescription: String? {
        switch self {
        case .authenticationRequired:
            return "You must be logged in to manage tasks."
        case .taskNotFound:
            return "Task not found."
        case .unauthorized:
            return "You don't have permission to modify this task."
        case .invalidInput(let message):
            return message
        case .multipleInProgressTasks(let currentTaskTitle):
            return "Only ONE task can be in progress at a time. Complete or pause '\(currentTaskTitle)' first."
        case .activeTaskLimitReached:
            return "You've reached the maximum of \(AppConstants.maxActiveTasks) active tasks. Complete or delete a task to add more."
        }
    }
}
