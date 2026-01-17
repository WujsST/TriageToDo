import Foundation

protocol TaskServiceProtocol {
    func createTask(title: String) async throws
    func createTask(title: String, category: String, isFocus: Bool, priorityOrder: Int) async throws -> UUID
    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask
    func fetchTasks() async throws -> [TodoTask]
    func fetchQueuedTasks() async throws -> [TodoTask]
    func updateTask(_ taskId: UUID, title: String, description: String?, category: TaskCategory) async throws -> TodoTask
    func updateTaskState(_ taskId: UUID, newState: TodoTaskState) async throws -> TodoTask
    func promoteTask(_ taskId: UUID) async throws -> TodoTask
    func deleteTask(_ taskId: UUID) async throws
    func updateFocusTasks(_ taskIds: [UUID]) async throws
    func updateTaskPriorities(_ taskIds: [UUID]) async throws
}
