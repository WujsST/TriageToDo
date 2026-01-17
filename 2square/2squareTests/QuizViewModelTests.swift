//
//  QuizViewModelTests.swift
//  2squareTests
//
//  Created by Dawid Stępień on 27/12/2025.
//

import XCTest
@testable import _square

/// Mock TaskService for testing
class QuizMockTaskService: TaskServiceProtocol {
    var createTaskCallCount = 0
    var createdTasks: [(title: String, category: String, isFocus: Bool, priorityOrder: Int)] = []
    var shouldFail = false

    func createTask(title: String) async throws {}

    func createTask(title: String, category: String, isFocus: Bool, priorityOrder: Int) async throws -> UUID {
        createTaskCallCount += 1
        createdTasks.append((title, category, isFocus, priorityOrder))
        if shouldFail { throw NSError(domain: "test", code: 1, userInfo: nil) }
        return UUID()
    }

    func createTask(title: String, description: String?, category: TaskCategory) async throws -> TodoTask {
        TodoTask(title: title, taskDescription: description, category: category, userId: "test")
    }
    func fetchTasks() async throws -> [TodoTask] { [] }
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

/// Unit tests for QuizViewModel
@MainActor
final class QuizViewModelTests: XCTestCase {
    var mockTaskService: QuizMockTaskService!
    var viewModel: QuizViewModel!

    override func setUp() async throws {
        mockTaskService = QuizMockTaskService()
        viewModel = QuizViewModel(taskService: mockTaskService)
    }

    override func tearDown() async throws {
        viewModel = nil
        mockTaskService = nil
        // Clean up UserDefaults
        UserDefaults.standard.removeObject(forKey: "quizInProgressAnswers")
        UserDefaults.standard.removeObject(forKey: "quizInProgressIndex")
        UserDefaults.standard.removeObject(forKey: "hasCompletedQuiz")
        UserDefaults.standard.removeObject(forKey: "quizCompletedAt")
    }

    // MARK: - Initialization Tests
    func testInitialization() {
        XCTAssertEqual(viewModel.questions.count, 3, "Should have 3 default questions")
        XCTAssertEqual(viewModel.currentQuestionIndex, 0, "Should start at first question")
        XCTAssertTrue(viewModel.answers.isEmpty, "Should have no answers initially")
        XCTAssertFalse(viewModel.isLoading, "Should not be loading initially")
        XCTAssertFalse(viewModel.isCompleted, "Should not be completed initially")
    }

    // MARK: - Answer Storage Tests
    func testAnswerQuestion() {
        let questionId = viewModel.questions[0].id
        viewModel.answerQuestion(questionId, answer: "Test answer")

        XCTAssertEqual(viewModel.answers[questionId], "Test answer", "Answer should be stored")
    }

    func testAnswerQuestionTrimsWhitespace() {
        let questionId = viewModel.questions[0].id
        viewModel.answerQuestion(questionId, answer: "  Test answer  ")

        XCTAssertEqual(viewModel.answers[questionId], "Test answer", "Answer should be trimmed")
    }

    func testUpdateCurrentAnswer() {
        viewModel.currentQuestionIndex = 0
        let questionId = viewModel.questions[0].id

        viewModel.updateCurrentAnswer("Current answer")

        XCTAssertEqual(viewModel.answers[questionId], "Current answer", "Current answer should update")
    }

    // MARK: - Navigation Tests
    func testNextQuestion() {
        XCTAssertEqual(viewModel.currentQuestionIndex, 0)

        viewModel.nextQuestion()
        XCTAssertEqual(viewModel.currentQuestionIndex, 1, "Should advance to next question")

        viewModel.nextQuestion()
        XCTAssertEqual(viewModel.currentQuestionIndex, 2, "Should advance to third question")

        viewModel.nextQuestion()
        XCTAssertEqual(viewModel.currentQuestionIndex, 2, "Should stay at last question")
    }

    func testPreviousQuestion() {
        viewModel.currentQuestionIndex = 2

        viewModel.previousQuestion()
        XCTAssertEqual(viewModel.currentQuestionIndex, 1, "Should go to previous question")

        viewModel.previousQuestion()
        XCTAssertEqual(viewModel.currentQuestionIndex, 0, "Should go to first question")

        viewModel.previousQuestion()
        XCTAssertEqual(viewModel.currentQuestionIndex, 0, "Should stay at first question")
    }

    func testSkipQuestion() {
        let questionId = viewModel.questions[0].id
        viewModel.skipCurrentQuestion()

        XCTAssertEqual(viewModel.answers[questionId], "", "Skipped question should have empty answer")
        XCTAssertEqual(viewModel.currentQuestionIndex, 1, "Should advance to next question")
    }

    // MARK: - Validation Tests
    func testCanProceed() {
        // Empty answer (skip) - allowed
        viewModel.updateCurrentAnswer("")
        XCTAssertTrue(viewModel.canProceed(), "Should allow empty answer (skip)")

        // Too short - not allowed
        viewModel.updateCurrentAnswer("ab")
        XCTAssertFalse(viewModel.canProceed(), "Should not allow answer < 3 chars")

        // Valid answer
        viewModel.updateCurrentAnswer("Valid answer")
        XCTAssertTrue(viewModel.canProceed(), "Should allow valid answer")

        // Whitespace only - treated as empty
        viewModel.updateCurrentAnswer("   ")
        XCTAssertTrue(viewModel.canProceed(), "Should allow whitespace (treated as skip)")
    }

    func testValidateAnswer() {
        XCTAssertFalse(viewModel.validateAnswer("ab"), "Should reject < 3 chars")
        XCTAssertTrue(viewModel.validateAnswer("abc"), "Should accept 3 chars")
        XCTAssertTrue(viewModel.validateAnswer("Valid answer"), "Should accept normal answer")

        let longAnswer = String(repeating: "a", count: 200)
        XCTAssertTrue(viewModel.validateAnswer(longAnswer), "Should accept 200 chars")

        let tooLongAnswer = String(repeating: "a", count: 201)
        XCTAssertFalse(viewModel.validateAnswer(tooLongAnswer), "Should reject > 200 chars")
    }

    // MARK: - Quiz Submission Tests
    func testSubmitQuizWithAllAnswers() async throws {
        // Answer all questions
        viewModel.answerQuestion(viewModel.questions[0].id, answer: "Work task")
        viewModel.answerQuestion(viewModel.questions[1].id, answer: "Personal goal")
        viewModel.answerQuestion(viewModel.questions[2].id, answer: "Health goal")

        try await viewModel.submitQuiz()

        XCTAssertEqual(mockTaskService.createTaskCallCount, 3, "Should create 3 tasks")
        XCTAssertTrue(viewModel.isCompleted, "Quiz should be completed")
        XCTAssertTrue(UserDefaults.standard.bool(forKey: "hasCompletedQuiz"), "Should mark quiz as completed")

        // Verify task details
        XCTAssertEqual(mockTaskService.createdTasks[0].title, "Work task")
        XCTAssertEqual(mockTaskService.createdTasks[0].category, "Work")
        XCTAssertTrue(mockTaskService.createdTasks[0].isFocus)
        XCTAssertEqual(mockTaskService.createdTasks[0].priorityOrder, 1)
    }

    func testSubmitQuizWithPartialAnswers() async throws {
        // Answer only 2 questions
        viewModel.answerQuestion(viewModel.questions[0].id, answer: "Work task")
        viewModel.answerQuestion(viewModel.questions[2].id, answer: "Health goal")

        try await viewModel.submitQuiz()

        XCTAssertEqual(mockTaskService.createTaskCallCount, 2, "Should create 2 tasks")
        XCTAssertTrue(viewModel.isCompleted, "Quiz should be completed")
    }

    func testSubmitQuizWithNoAnswers() async throws {
        // Skip all questions
        try await viewModel.submitQuiz()

        XCTAssertEqual(mockTaskService.createTaskCallCount, 0, "Should create 0 tasks")
        XCTAssertTrue(viewModel.isCompleted, "Quiz should still be completed")
    }

    func testSubmitQuizHandlesErrors() async {
        mockTaskService.shouldFail = true
        viewModel.answerQuestion(viewModel.questions[0].id, answer: "Work task")

        do {
            try await viewModel.submitQuiz()
            XCTFail("Should throw error")
        } catch {
            XCTAssertNotNil(viewModel.errorMessage, "Should set error message")
        }
    }

    func testSubmitQuizTruncatesLongAnswers() async throws {
        let longAnswer = String(repeating: "a", count: 250)
        viewModel.answerQuestion(viewModel.questions[0].id, answer: longAnswer)

        try await viewModel.submitQuiz()

        XCTAssertEqual(mockTaskService.createdTasks[0].title.count, 200, "Should truncate to 200 chars")
    }

    // MARK: - Computed Properties Tests
    func testCurrentQuestion() {
        XCTAssertNotNil(viewModel.currentQuestion, "Should have current question")
        XCTAssertEqual(viewModel.currentQuestion?.order, 1, "First question should have order 1")

        viewModel.currentQuestionIndex = 2
        XCTAssertEqual(viewModel.currentQuestion?.order, 3, "Third question should have order 3")
    }

    func testProgress() {
        XCTAssertEqual(viewModel.progress, 1.0/3.0, accuracy: 0.01, "Progress should be 1/3")

        viewModel.currentQuestionIndex = 1
        XCTAssertEqual(viewModel.progress, 2.0/3.0, accuracy: 0.01, "Progress should be 2/3")

        viewModel.currentQuestionIndex = 2
        XCTAssertEqual(viewModel.progress, 3.0/3.0, accuracy: 0.01, "Progress should be 3/3")
    }

    func testIsLastQuestion() {
        XCTAssertFalse(viewModel.isLastQuestion, "First question should not be last")

        viewModel.currentQuestionIndex = 2
        XCTAssertTrue(viewModel.isLastQuestion, "Third question should be last")
    }

    func testIsFirstQuestion() {
        XCTAssertTrue(viewModel.isFirstQuestion, "Should be first question")

        viewModel.currentQuestionIndex = 1
        XCTAssertFalse(viewModel.isFirstQuestion, "Second question should not be first")
    }

    // MARK: - Edge Case Tests
    func testQuizProgressPersistence() {
        // Answer some questions
        viewModel.answerQuestion(viewModel.questions[0].id, answer: "Test answer")
        viewModel.currentQuestionIndex = 1

        // Create new ViewModel (simulating app restart)
        let newViewModel = QuizViewModel(taskService: mockTaskService)

        // Should restore progress
        XCTAssertEqual(newViewModel.currentQuestionIndex, 1, "Should restore question index")
        XCTAssertEqual(newViewModel.answers[viewModel.questions[0].id], "Test answer", "Should restore answers")
    }

    func testProgressClearedOnCompletion() async throws {
        viewModel.answerQuestion(viewModel.questions[0].id, answer: "Work task")

        try await viewModel.submitQuiz()

        // Progress should be cleared
        XCTAssertNil(UserDefaults.standard.data(forKey: "quizInProgressAnswers"), "Should clear saved answers")
        XCTAssertEqual(UserDefaults.standard.integer(forKey: "quizInProgressIndex"), 0, "Should reset index")
    }
}
