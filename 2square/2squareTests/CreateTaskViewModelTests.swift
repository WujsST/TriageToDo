//
//  CreateTaskViewModelTests.swift
//  2squareTests
//
//  Created by AI Dev Agent on 27/12/2025.
//

import XCTest
@testable import _square

@MainActor
final class CreateTaskViewModelTests: XCTestCase {
    var viewModel: CreateTaskViewModel!
    var mockTaskService: MockTaskService!

    override func setUp() async throws {
        mockTaskService = MockTaskService()
        viewModel = CreateTaskViewModel(taskService: mockTaskService)
    }

    override func tearDown() {
        viewModel = nil
        mockTaskService = nil
    }

    // MARK: - Validation Tests

    func testValidateInput_ValidTitle() {
        // Given
        viewModel.title = "Valid task title"

        // When
        let isValid = viewModel.validateInput()

        // Then
        XCTAssertTrue(isValid)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testValidateInput_EmptyTitle() {
        // Given
        viewModel.title = ""

        // When
        let isValid = viewModel.validateInput()

        // Then
        XCTAssertFalse(isValid)
        XCTAssertEqual(viewModel.errorMessage, "Title is required")
    }

    func testValidateInput_WhitespaceOnlyTitle() {
        // Given
        viewModel.title = "   "

        // When
        let isValid = viewModel.validateInput()

        // Then
        XCTAssertFalse(isValid)
        XCTAssertEqual(viewModel.errorMessage, "Title is required")
    }

    func testValidateInput_TooShortTitle() {
        // Given
        viewModel.title = "ab"

        // When
        let isValid = viewModel.validateInput()

        // Then
        XCTAssertFalse(isValid)
        XCTAssertEqual(viewModel.errorMessage, "Title must be at least 3 characters")
    }

    func testValidateInput_TooLongTitle() {
        // Given
        viewModel.title = String(repeating: "a", count: 201)

        // When
        let isValid = viewModel.validateInput()

        // Then
        XCTAssertFalse(isValid)
        XCTAssertEqual(viewModel.errorMessage, "Title must be less than 200 characters")
    }

    func testValidateInput_TooLongDescription() {
        // Given
        viewModel.title = "Valid title"
        viewModel.taskDescription = String(repeating: "a", count: 1001)

        // When
        let isValid = viewModel.validateInput()

        // Then
        XCTAssertFalse(isValid)
        XCTAssertEqual(viewModel.errorMessage, "Description must be less than 1000 characters")
    }

    func testValidateInput_ExactMinLength() {
        // Given
        viewModel.title = "abc" // exactly 3 characters

        // When
        let isValid = viewModel.validateInput()

        // Then
        XCTAssertTrue(isValid)
    }

    // MARK: - Create Task Tests

    func testCreateTask_Success() async throws {
        // Given
        viewModel.title = "New task"
        viewModel.taskDescription = "Task description"
        viewModel.selectedCategory = .work

        let expectedTask = TodoTask(
            title: "New task",
            taskDescription: "Task description",
            category: .work,
            userId: "test"
        )
        mockTaskService.taskToReturn = expectedTask

        // When
        let createdTask = try await viewModel.createTask()

        // Then
        XCTAssertEqual(createdTask.title, "New task")
        XCTAssertEqual(createdTask.taskDescription, "Task description")
        XCTAssertEqual(createdTask.category, .work)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testCreateTask_TrimsWhitespace() async throws {
        // Given
        viewModel.title = "  Task with spaces  "
        viewModel.taskDescription = "  Description with spaces  "

        // When
        _ = try await viewModel.createTask()

        // Then
        XCTAssertEqual(mockTaskService.lastCreatedTitle, "Task with spaces")
        XCTAssertEqual(mockTaskService.lastCreatedDescription, "Description with spaces")
    }

    func testCreateTask_EmptyDescriptionConvertsToNil() async throws {
        // Given
        viewModel.title = "Task title"
        viewModel.taskDescription = ""

        // When
        _ = try await viewModel.createTask()

        // Then
        XCTAssertNil(mockTaskService.lastCreatedDescription)
    }

    func testCreateTask_ResetsFormAfterSuccess() async throws {
        // Given
        viewModel.title = "Task"
        viewModel.taskDescription = "Description"
        viewModel.selectedCategory = .personal

        // When
        _ = try await viewModel.createTask()

        // Then
        XCTAssertEqual(viewModel.title, "")
        XCTAssertEqual(viewModel.taskDescription, "")
        XCTAssertEqual(viewModel.selectedCategory, .work) // default
        XCTAssertNil(viewModel.errorMessage)
    }

    func testCreateTask_ThrowsErrorOnInvalidInput() async throws {
        // Given
        viewModel.title = "ab" // too short

        // When/Then
        do {
            _ = try await viewModel.createTask()
            XCTFail("Should have thrown error")
        } catch {
            // Expected error
            XCTAssertNotNil(error)
        }
    }

    func testCreateTask_HandlesServiceError() async throws {
        // Given
        viewModel.title = "Valid task"
        mockTaskService.shouldThrowError = true

        // When/Then
        do {
            _ = try await viewModel.createTask()
            XCTFail("Should have thrown error")
        } catch {
            // Expected error
            XCTAssertNotNil(viewModel.errorMessage)
            XCTAssertFalse(viewModel.isLoading)
        }
    }

    // MARK: - Helper Tests

    func testCanSave_ValidInput() {
        // Given
        viewModel.title = "Valid task"

        // Then
        XCTAssertTrue(viewModel.canSave)
    }

    func testCanSave_EmptyTitle() {
        // Given
        viewModel.title = ""

        // Then
        XCTAssertFalse(viewModel.canSave)
    }

    func testCanSave_WhileLoading() {
        // Given
        viewModel.title = "Valid task"
        viewModel.isLoading = true

        // Then
        XCTAssertFalse(viewModel.canSave)
    }

    func testResetForm() {
        // Given
        viewModel.title = "Task"
        viewModel.taskDescription = "Description"
        viewModel.selectedCategory = .health
        viewModel.errorMessage = "Some error"

        // When
        viewModel.resetForm()

        // Then
        XCTAssertEqual(viewModel.title, "")
        XCTAssertEqual(viewModel.taskDescription, "")
        XCTAssertEqual(viewModel.selectedCategory, .work)
        XCTAssertNil(viewModel.errorMessage)
    }
}

// MARK: - Mock Task Service for Testing

class MockTaskService: TaskServiceProtocol {
    var tasksToReturn: [TodoTask] = []
    var taskToReturn: TodoTask?
    var shouldThrowError = false
    var lastCreatedTitle: String?
    var lastCreatedDescription: String?
    var lastCreatedCategory: TaskCategory?

    func createTask(title: String) async throws {
        // Legacy method
    }

    func createTask(title: String, category: String, isFocus: Bool, priorityOrder: Int) async throws -> UUID {
        // Legacy method
        return UUID()
    }

    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        if shouldThrowError {
            throw TaskServiceError.invalidInput("Mock error")
        }

        lastCreatedTitle = title
        lastCreatedDescription = description
        lastCreatedCategory = category

        if let task = taskToReturn {
            return task
        }

        return TodoTask(
            title: title,
            taskDescription: description,
            category: category,
            userId: "test-user"
        )
    }

    func fetchTasks() async throws -> [TodoTask] {
        if shouldThrowError {
            throw TaskServiceError.authenticationRequired
        }
        return tasksToReturn
    }

    func fetchQueuedTasks() async throws -> [TodoTask] { [] }
    func updateTask(_ taskId: UUID, title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        TodoTask(id: taskId, title: title, taskDescription: description, category: category, userId: "test")
    }
    func updateTaskState(_ taskId: UUID, newState: TodoTaskState) async throws -> TodoTask {
        TodoTask(id: taskId, title: "Task", category: .work, state: newState, userId: "test")
    }
    func promoteTask(_ taskId: UUID) async throws -> TodoTask {
        TodoTask(id: taskId, title: "Task", category: .work, userId: "test")
    }
    func deleteTask(_ taskId: UUID) async throws {}
    func updateFocusTasks(_ taskIds: [UUID]) async throws {}
    func updateTaskPriorities(_ taskIds: [UUID]) async throws {}
}
