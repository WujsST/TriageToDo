import CoreData

class TaskRepository {
    private let viewContext = CoreDataStack.shared.viewContext

    func createTask(id: UUID, title: String, task_description: String?, created_at: Date, is_focus: Bool, priority_order: Int16, is_queued: Bool, state: String) {
        let task = TaskEntity(context: viewContext)
        task.id = id
        task.title = title
        task.task_description = task_description
        task.created_at = created_at
        task.is_focus = is_focus
        task.priority_order = priority_order
        task.is_queued = is_queued
        task.state = state
        CoreDataStack.shared.saveContext()
    }

    func getAllTasks() -> [TaskEntity] {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching tasks: \(error)")
            return []
        }
    }
}
