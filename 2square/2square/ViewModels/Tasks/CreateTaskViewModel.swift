//
//  CreateTaskViewModel.swift
//  2square
//
//  Created by AI Dev Agent on 27/12/2025.
//

import Foundation
import Combine

@MainActor
class CreateTaskViewModel: ObservableObject {
    // MARK: - Published Properties

    @Published var title: String = ""
    @Published var taskDescription: String = ""
    @Published var selectedCategory: TaskCategory = .work
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol

    // MARK: - Initialization

    init(taskService: TaskServiceProtocol) {
        self.taskService = taskService
    }

    // MARK: - Public Methods

    func createTask() async throws -> TodoTask {
        // Validate input
        guard validateInput() else {
            throw TaskServiceError.invalidInput("Title must be at least 3 characters")
        }

        isLoading = true
        errorMessage = nil

        do {
            let task = try await taskService.createTask(
                title: title.trimmingCharacters(in: .whitespacesAndNewlines),
                description: taskDescription.isEmpty ? nil : taskDescription.trimmingCharacters(in: .whitespacesAndNewlines),
                category: selectedCategory
            )

            // Reset form after successful creation
            resetForm()

            isLoading = false
            return task
        } catch {
            isLoading = false
            errorMessage = error.localizedDescription
            throw error
        }
    }

    func validateInput() -> Bool {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)

        // Title must not be empty
        guard !trimmedTitle.isEmpty else {
            errorMessage = "Title is required"
            return false
        }

        // Title must be at least 3 characters
        guard trimmedTitle.count >= 3 else {
            errorMessage = "Title must be at least 3 characters"
            return false
        }

        // Title max length
        guard trimmedTitle.count <= 200 else {
            errorMessage = "Title must be less than 200 characters"
            return false
        }

        // Description max length (if provided)
        if !taskDescription.isEmpty {
            guard taskDescription.count <= 1000 else {
                errorMessage = "Description must be less than 1000 characters"
                return false
            }
        }

        errorMessage = nil
        return true
    }

    func resetForm() {
        title = ""
        taskDescription = ""
        selectedCategory = .work
        errorMessage = nil
    }

    // MARK: - Validation Helpers

    var isValid: Bool {
        validateInput()
    }

    var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isLoading
    }
}
