//
//  TaskDetailViewModel.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation
import Combine

@MainActor
class TaskDetailViewModel: ObservableObject {
    // MARK: - Published Properties

    @Published var title: String
    @Published var taskDescription: String
    @Published var selectedCategory: TaskCategory
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var hasUnsavedChanges: Bool = false

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol
    private let task: TodoTask
    private let originalTitle: String
    private let originalDescription: String
    private let originalCategory: TaskCategory

    // MARK: - Computed Properties

    var canSave: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty &&
        title.count >= 3 &&
        title.count <= 200 &&
        (taskDescription.isEmpty || taskDescription.count <= 1000) &&
        hasUnsavedChanges
    }

    var formattedCreatedDate: String {
        task.createdAt.formatted(date: .abbreviated, time: .shortened)
    }

    var formattedUpdatedDate: String? {
        task.updatedAt?.formatted(date: .abbreviated, time: .shortened)
    }

    // MARK: - Initialization

    init(task: TodoTask, taskService: TaskServiceProtocol) {
        self.task = task
        self.taskService = taskService
        self.title = task.title
        self.taskDescription = task.taskDescription ?? ""
        self.selectedCategory = task.category
        self.originalTitle = task.title
        self.originalDescription = task.taskDescription ?? ""
        self.originalCategory = task.category
    }

    // MARK: - Public Methods

    func detectChanges() {
        hasUnsavedChanges = title != originalTitle ||
                           taskDescription != originalDescription ||
                           selectedCategory != originalCategory
    }

    func saveChanges() async throws -> TodoTask {
        isLoading = true
        errorMessage = nil

        do {
            let updatedTask = try await taskService.updateTask(
                task.id,
                title: title,
                description: taskDescription.isEmpty ? nil : taskDescription,
                category: selectedCategory
            )

            isLoading = false
            hasUnsavedChanges = false
            return updatedTask
        } catch let error as TaskServiceError {
            errorMessage = error.errorDescription
            isLoading = false
            throw error
        } catch {
            errorMessage = "Failed to save changes: \(error.localizedDescription)"
            isLoading = false
            throw error
        }
    }

    func validateInput() -> Bool {
        let trimmedTitle = title.trimmingCharacters(in: .whitespaces)

        if trimmedTitle.isEmpty {
            errorMessage = "Title cannot be empty"
            return false
        }

        if trimmedTitle.count < 3 {
            errorMessage = "Title must be at least 3 characters"
            return false
        }

        if trimmedTitle.count > 200 {
            errorMessage = "Title cannot exceed 200 characters"
            return false
        }

        if taskDescription.count > 1000 {
            errorMessage = "Description cannot exceed 1000 characters"
            return false
        }

        errorMessage = nil
        return true
    }
}
