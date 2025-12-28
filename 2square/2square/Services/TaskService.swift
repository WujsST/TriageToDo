import Foundation

class TaskService: TaskServiceProtocol {
    private let taskRepository: TaskRepository
    private let authService: AuthServiceProtocol

    init(taskRepository: TaskRepository, authService: AuthServiceProtocol) {
        self.taskRepository = taskRepository
        self.authService = authService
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
        return taskId
    }

    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        // Get current user ID
        guard let currentUser = try await authService.getCurrentUser() else {
            throw TaskServiceError.authenticationRequired
        }

        // Create task in repository
        let taskEntity = taskRepository.createTask(
            id: UUID(),
            title: title,
            description: description,
            category: category.rawValue,
            state: TodoTaskState.notStarted.rawValue,
            isFocus: false,
            priorityOrder: 0,
            isQueued: false,
            userId: currentUser.id.uuidString
        )

        // Convert to TodoTask model
        return taskEntityToTask(taskEntity)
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
}

// MARK: - Task Service Errors

enum TaskServiceError: LocalizedError {
    case authenticationRequired
    case taskNotFound
    case invalidInput(String)

    var errorDescription: String? {
        switch self {
        case .authenticationRequired:
            return "You must be logged in to manage tasks."
        case .taskNotFound:
            return "Task not found."
        case .invalidInput(let message):
            return message
        }
    }
}
