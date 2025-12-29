//
//  TaskListViewModel.swift
//  2square
//
//  Created by AI Dev Agent on 27/12/2025.
//

import Foundation
import Combine

@MainActor
class TaskListViewModel: ObservableObject {
    // MARK: - Published Properties

    @Published var tasks: [TodoTask] = []
    @Published var groupedTasks: [TaskCategory: [TodoTask]] = [:]
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var showCompletedTasks: Bool = true

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Computed Properties

    var isEmpty: Bool {
        tasks.isEmpty
    }

    var activeTasks: [TodoTask] {
        tasks.filter { $0.isActive }
    }

    // MARK: - Initialization

    init(taskService: TaskServiceProtocol) {
        self.taskService = taskService
    }

    // MARK: - Public Methods

    func fetchTasks() async {
        isLoading = true
        errorMessage = nil

        do {
            tasks = try await taskService.fetchTasks()
            groupTasksByCategory()
        } catch {
            errorMessage = "Failed to load tasks: \(error.localizedDescription)"
            tasks = []
            groupedTasks = [:]
        }

        isLoading = false
    }

    func refreshTasks() async {
        await fetchTasks()
    }

    func groupTasksByCategory() {
        // Filter tasks based on showCompletedTasks setting
        let tasksToGroup = showCompletedTasks ? tasks : activeTasks

        // Group tasks by category
        let grouped = Dictionary(grouping: tasksToGroup, by: { $0.category })

        // Sort tasks within each category by creation date (newest first)
        self.groupedTasks = grouped.mapValues { tasks in
            tasks.sorted { $0.createdAt > $1.createdAt }
        }
    }

    func toggleShowCompleted() {
        showCompletedTasks.toggle()
        groupTasksByCategory()
    }

    func deleteTask(_ task: TodoTask) async {
        do {
            try await taskService.deleteTask(task.id)

            // Remove from local array
            tasks.removeAll { $0.id == task.id }
            groupTasksByCategory()
        } catch {
            errorMessage = "Failed to delete task: \(error.localizedDescription)"
        }
    }

    // MARK: - Category Helpers

    func tasksForCategory(_ category: TaskCategory) -> [TodoTask] {
        groupedTasks[category] ?? []
    }

    func taskCountForCategory(_ category: TaskCategory) -> Int {
        tasksForCategory(category).count
    }

    func hasTasksInCategory(_ category: TaskCategory) -> Bool {
        taskCountForCategory(category) > 0
    }
}
