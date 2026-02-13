import CoreData

class TaskRepository {
    private let viewContext = CoreDataStack.shared.viewContext

    // MARK: - Migration

    func migrateAllTasks() {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()

        do {
            let allTasks = try viewContext.fetch(request)
            print("🔧 Migrating \(allTasks.count) tasks...")

            for task in allTasks {
                var needsSave = false

                // Fix category
                if task.category == nil || task.category?.isEmpty == true {
                    task.category = "Work"
                    needsSave = true
                    print("  ✓ Fixed category for task: \(task.title ?? "untitled")")
                }

                // Fix user_id
                if task.user_id == nil || task.user_id?.isEmpty == true {
                    task.user_id = "legacy-user"
                    needsSave = true
                    print("  ✓ Fixed user_id for task: \(task.title ?? "untitled")")
                }

                // Fix state
                if task.state == nil || task.state?.isEmpty == true {
                    task.state = "not_started"
                    needsSave = true
                    print("  ✓ Fixed state for task: \(task.title ?? "untitled")")
                }

                if needsSave {
                    task.updated_at = Date()
                }
            }

            if viewContext.hasChanges {
                try viewContext.save()
                print("✅ Migration completed successfully!")
            } else {
                print("✅ No migration needed - all tasks are valid")
            }
        } catch {
            print("❌ Migration error: \(error)")
            print("❌ Error details: \(error.localizedDescription)")
        }
    }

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
        // Set required fields with defaults for legacy compatibility
        task.category = "Work"
        task.user_id = "legacy-user"
        CoreDataStack.shared.saveContext()
    }

    func createTask(
        id: UUID,
        title: String,
        description: String?,
        category: String,
        state: String,
        isFocus: Bool,
        priorityOrder: Int16,
        isQueued: Bool,
        userId: String
    ) -> TaskEntity {
        let task = TaskEntity(context: viewContext)
        task.id = id
        task.title = title
        task.task_description = description ?? ""
        task.category = category
        task.state = state
        task.is_focus = isFocus
        task.priority_order = priorityOrder
        task.is_queued = isQueued
        task.user_id = userId
        task.created_at = Date()
        task.updated_at = Date()
        task.completed_at = Date.distantPast

        CoreDataStack.shared.saveContext()
        return task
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

    func getTasksForUser(userId: String) -> [TaskEntity] {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        request.predicate = NSPredicate(format: "user_id == %@", userId)
        request.sortDescriptors = [NSSortDescriptor(key: "created_at", ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching tasks for user: \(error)")
            return []
        }
    }

    func updateTask(_ task: TaskEntity) throws {
        // Ensure all required fields are set before saving
        if task.task_description == nil {
            task.task_description = ""
        }
        if task.completed_at == nil {
            task.completed_at = Date.distantPast
        }
        if task.category == nil || task.category?.isEmpty == true {
            task.category = "Work"
        }
        if task.user_id == nil || task.user_id?.isEmpty == true {
            task.user_id = "legacy-user"
        }
        if task.state == nil || task.state?.isEmpty == true {
            task.state = TodoTaskState.notStarted.rawValue
        }

        task.updated_at = Date()
        CoreDataStack.shared.saveContext()
    }

    func deleteTask(_ task: TaskEntity) throws {
        viewContext.delete(task)
        CoreDataStack.shared.saveContext()
    }

    func getTaskById(_ id: UUID) -> TaskEntity? {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
        request.fetchLimit = 1

        do {
            return try viewContext.fetch(request).first
        } catch {
            print("Error fetching task by ID: \(error)")
            return nil
        }
    }

    func getInProgressTaskForUser(userId: String, excludingTaskId: UUID? = nil) -> TaskEntity? {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()

        if let excludingId = excludingTaskId {
            request.predicate = NSPredicate(
                format: "user_id == %@ AND state == %@ AND id != %@",
                userId,
                TodoTaskState.inProgress.rawValue,
                excludingId as CVarArg
            )
        } else {
            request.predicate = NSPredicate(
                format: "user_id == %@ AND state == %@",
                userId,
                TodoTaskState.inProgress.rawValue
            )
        }
        request.fetchLimit = 1

        do {
            return try viewContext.fetch(request).first
        } catch {
            print("Error fetching in-progress task: \(error)")
            return nil
        }
    }

    func countActiveTasksForUser(userId: String) -> Int {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        request.predicate = NSPredicate(
            format: "user_id == %@ AND is_queued == NO AND state != %@",
            userId,
            TodoTaskState.completed.rawValue
        )

        do {
            return try viewContext.count(for: request)
        } catch {
            print("Error counting active tasks: \(error)")
            return 0
        }
    }

    func maxPriorityOrderForUser(userId: String) -> Int16 {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        request.predicate = NSPredicate(format: "user_id == %@", userId)
        request.sortDescriptors = [NSSortDescriptor(key: "priority_order", ascending: false)]
        request.fetchLimit = 1

        do {
            if let highest = try viewContext.fetch(request).first {
                return highest.priority_order
            }
        } catch {
            print("Error fetching max priority order: \(error)")
        }

        return -1
    }

    func getQueuedTasksForUser(userId: String) -> [TaskEntity] {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        request.predicate = NSPredicate(format: "user_id == %@ AND is_queued == YES", userId)
        request.sortDescriptors = [NSSortDescriptor(key: "created_at", ascending: true)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching queued tasks: \(error)")
            return []
        }
    }

    func getOldestQueuedTaskForUser(userId: String) -> TaskEntity? {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        request.predicate = NSPredicate(format: "user_id == %@ AND is_queued == YES", userId)
        request.sortDescriptors = [NSSortDescriptor(key: "created_at", ascending: true)]
        request.fetchLimit = 1

        do {
            return try viewContext.fetch(request).first
        } catch {
            print("Error fetching oldest queued task: \(error)")
            return nil
        }
    }

    func updateFocusStatus(taskId: UUID, isFocus: Bool, priorityOrder: Int16) throws {
        guard let task = getTaskById(taskId) else {
            throw NSError(domain: "TaskRepository", code: 404, userInfo: [NSLocalizedDescriptionKey: "Task not found"])
        }

        // Ensure ALL required fields are set (fix for legacy tasks)
        if task.task_description == nil {
            task.task_description = ""
        }
        if task.completed_at == nil {
            task.completed_at = Date.distantPast
        }
        if task.category == nil || task.category?.isEmpty == true {
            task.category = "Work"
        }
        if task.state == nil || task.state?.isEmpty == true {
            task.state = TodoTaskState.notStarted.rawValue
        }
        if task.user_id == nil || task.user_id?.isEmpty == true {
            task.user_id = "legacy-user"
        }

        task.is_focus = isFocus
        task.priority_order = priorityOrder

        try updateTask(task)
    }

    func clearAllFocusFlags(userId: String) throws {
        let request: NSFetchRequest<TaskEntity> = TaskEntity.fetchRequest()
        // Clear focus for both current user and legacy tasks
        request.predicate = NSPredicate(format: "(user_id == %@ OR user_id == %@) AND is_focus == YES", userId, "legacy-user")

        do {
            let focusTasks = try viewContext.fetch(request)
            for task in focusTasks {
                // Ensure ALL required fields are set (fix for legacy tasks)
                if task.category == nil || task.category?.isEmpty == true {
                    task.category = "Work"
                }
                if task.state == nil || task.state?.isEmpty == true {
                    task.state = TodoTaskState.notStarted.rawValue
                }
                // Update legacy tasks to use current userId
                if task.user_id == nil || task.user_id?.isEmpty == true || task.user_id == "legacy-user" {
                    task.user_id = userId
                }

                task.is_focus = false
                task.priority_order = 0
            }
            try viewContext.save()
        } catch {
            print("Error clearing focus flags: \(error)")
            print("Validation error details: \(error.localizedDescription)")
            throw error
        }
    }

    func updatePriorityOrder(taskId: UUID, priorityOrder: Int16, userId: String) throws {
        guard let task = getTaskById(taskId) else {
            throw NSError(domain: "TaskRepository", code: 404, userInfo: [NSLocalizedDescriptionKey: "Task not found"])
        }

        // Ensure ALL required fields are set
        if task.task_description == nil {
            task.task_description = ""
        }
        if task.completed_at == nil {
            task.completed_at = Date.distantPast
        }
        if task.category == nil || task.category?.isEmpty == true {
            task.category = "Work"
        }
        if task.state == nil || task.state?.isEmpty == true {
            task.state = TodoTaskState.notStarted.rawValue
        }
        if task.user_id == nil || task.user_id?.isEmpty == true {
            task.user_id = userId
        }

        task.priority_order = priorityOrder
        try updateTask(task)
    }
}
