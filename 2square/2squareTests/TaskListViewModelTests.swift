//
//  TaskListViewModelTests.swift
//  2squareTests
//
//  Created by AI Dev Agent on 27/12/2025.
//

import XCTest
@testable import _square

@MainActor
final class TaskListViewModelTests: XCTestCase {
    var viewModel: TaskListViewModel!
    var mockTaskService: MockTaskService!

    override func setUp() async throws {
        mockTaskService = MockTaskService()
        viewModel = TaskListViewModel(taskService: mockTaskService)
    }

    override func tearDown() {
        viewModel = nil
        mockTaskService = nil
    }

    // MARK: - Fetch Tasks Tests

    func testFetchTasks_Success() async throws {
        // Given
        let expectedTasks = Task.samples
        mockTaskService.tasksToReturn = expectedTasks

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertEqual(viewModel.tasks.count, expectedTasks.count)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testFetchTasks_Error() async throws {
        // Given
        mockTaskService.shouldThrowError = true

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertTrue(viewModel.tasks.isEmpty)
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }

    // MARK: - Grouping Tests

    func testGroupTasksByCategory() async throws {
        // Given
        let workTask = TodoTask(title: "Work task", category: .work, userId: "test")
        let personalTask = TodoTask(title: "Personal task", category: .personal, userId: "test")
        let healthTask = TodoTask(title: "Health task", category: .health, userId: "test")
        mockTaskService.tasksToReturn = [workTask, personalTask, healthTask]

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertEqual(viewModel.groupedTasks.keys.count, 3)
        XCTAssertEqual(viewModel.groupedTasks[.work]?.count, 1)
        XCTAssertEqual(viewModel.groupedTasks[.personal]?.count, 1)
        XCTAssertEqual(viewModel.groupedTasks[.health]?.count, 1)
    }

    func testGroupTasksByCategory_SortsNewestFirst() async throws {
        // Given
        let oldTask = TodoTask(
            title: "Old task",
            category: .work,
            createdAt: Date().addingTimeInterval(-3600),
            userId: "test"
        )
        let newTask = TodoTask(
            title: "New task",
            category: .work,
            createdAt: Date(),
            userId: "test"
        )
        mockTaskService.tasksToReturn = [oldTask, newTask]

        // When
        await viewModel.fetchTasks()

        // Then
        let workTasks = viewModel.groupedTasks[.work]
        XCTAssertEqual(workTasks?.first?.title, "New task")
        XCTAssertEqual(workTasks?.last?.title, "Old task")
    }

    // MARK: - Empty State Tests

    func testIsEmpty_WhenNoTasks() async throws {
        // Given
        mockTaskService.tasksToReturn = []

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertTrue(viewModel.isEmpty)
    }

    func testIsEmpty_WhenHasTasks() async throws {
        // Given
        mockTaskService.tasksToReturn = [Task(title: "Test", category: .work, userId: "test")]

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertFalse(viewModel.isEmpty)
    }

    // MARK: - Category Helper Tests

    func testTasksForCategory() async throws {
        // Given
        let workTask1 = TodoTask(title: "Work 1", category: .work, userId: "test")
        let workTask2 = TodoTask(title: "Work 2", category: .work, userId: "test")
        let personalTask = TodoTask(title: "Personal", category: .personal, userId: "test")
        mockTaskService.tasksToReturn = [workTask1, workTask2, personalTask]

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertEqual(viewModel.tasksForCategory(.work).count, 2)
        XCTAssertEqual(viewModel.tasksForCategory(.personal).count, 1)
        XCTAssertEqual(viewModel.tasksForCategory(.health).count, 0)
    }

    func testTaskCountForCategory() async throws {
        // Given
        mockTaskService.tasksToReturn = [
            TodoTask(title: "Work", category: .work, userId: "test"),
            TodoTask(title: "Work 2", category: .work, userId: "test")
        ]

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertEqual(viewModel.taskCountForCategory(.work), 2)
        XCTAssertEqual(viewModel.taskCountForCategory(.personal), 0)
    }

    func testHasTasksInCategory() async throws {
        // Given
        mockTaskService.tasksToReturn = [Task(title: "Work", category: .work, userId: "test")]

        // When
        await viewModel.fetchTasks()

        // Then
        XCTAssertTrue(viewModel.hasTasksInCategory(.work))
        XCTAssertFalse(viewModel.hasTasksInCategory(.personal))
    }
}
