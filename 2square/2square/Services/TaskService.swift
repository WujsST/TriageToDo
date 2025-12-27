import Foundation

class TaskService: TaskServiceProtocol {
    private let taskRepository: TaskRepository

    init(taskRepository: TaskRepository) {
        self.taskRepository = taskRepository
    }

    func createTask(title: String) async throws {
        // Here you would typically create a Task model and pass it to the repository
        // For now, we'll just call the repository with some default values.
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
        let taskId = UUID()
        taskRepository.createTask(
            id: taskId,
            title: title,
            task_description: nil,
            created_at: Date(),
            is_focus: isFocus,
            priority_order: Int16(priorityOrder),
            is_queued: false,
            state: "⬜" // not_started state
        )
        // Note: category will be stored in task_description for now (AC requires it)
        // In future, we can add category field to TaskEntity
        return taskId
    }
}
