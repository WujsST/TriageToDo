import Foundation

protocol TaskServiceProtocol {
    func createTask(title: String) async throws
    func createTask(title: String, category: String, isFocus: Bool, priorityOrder: Int) async throws -> UUID
    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask
    func fetchTasks() async throws -> [TodoTask]
    // Add other methods for fetching, updating, and deleting tasks here
}
