//
//  QuizViewModel.swift
//  2square
//
//  Created by Dawid Stępień on 27/12/2025.
//

import Foundation
import Combine

/// Errors that can occur during quiz submission
enum QuizError: LocalizedError {
    case taskCreationFailed(Int) // Number of failed tasks
    case noAnswersProvided
    case authenticationRequired
    case networkError(Error)

    var errorDescription: String? {
        switch self {
        case .taskCreationFailed(let count):
            return "Failed to create \(count) task(s). Please try again."
        case .noAnswersProvided:
            return nil // Not an error - proceed to main screen
        case .authenticationRequired:
            return "Please sign in to continue."
        case .networkError:
            return "Network error. Your tasks will be created when you're back online."
        }
    }
}

/// ViewModel managing onboarding quiz state and task creation
@MainActor
class QuizViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var questions: [QuizQuestion]
    @Published var answers: [UUID: String] = [:]
    @Published var currentQuestionIndex: Int = 0
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var isCompleted: Bool = false

    // MARK: - Dependencies
    private let taskService: TaskServiceProtocol

    // MARK: - Computed Properties
    var currentQuestion: QuizQuestion? {
        guard currentQuestionIndex < questions.count else { return nil }
        return questions[currentQuestionIndex]
    }

    var currentAnswer: String {
        guard let question = currentQuestion else { return "" }
        return answers[question.id] ?? ""
    }

    var progress: Double {
        guard !questions.isEmpty else { return 0 }
        return Double(currentQuestionIndex + 1) / Double(questions.count)
    }

    var isLastQuestion: Bool {
        currentQuestionIndex == questions.count - 1
    }

    var isFirstQuestion: Bool {
        currentQuestionIndex == 0
    }

    // MARK: - Initialization
    init(taskService: TaskServiceProtocol, questions: [QuizQuestion] = QuizQuestion.defaultQuestions) {
        self.taskService = taskService
        self.questions = questions
        loadSavedProgress()
    }

    // MARK: - Persistence (Edge Case: App termination during quiz)
    private func loadSavedProgress() {
        // Restore quiz progress if app was terminated mid-quiz
        if let savedAnswersData = UserDefaults.standard.data(forKey: "quizInProgressAnswers"),
           let savedAnswers = try? JSONDecoder().decode([String: String].self, from: savedAnswersData) {
            // Convert saved String keys back to UUID
            for (key, value) in savedAnswers {
                if let uuid = UUID(uuidString: key) {
                    answers[uuid] = value
                }
            }
        }
        currentQuestionIndex = UserDefaults.standard.integer(forKey: "quizInProgressIndex")
    }

    private func saveProgress() {
        // Save progress in case app terminates
        let answersDictionary = answers.reduce(into: [String: String]()) { result, pair in
            result[pair.key.uuidString] = pair.value
        }
        if let encoded = try? JSONEncoder().encode(answersDictionary) {
            UserDefaults.standard.set(encoded, forKey: "quizInProgressAnswers")
        }
        UserDefaults.standard.set(currentQuestionIndex, forKey: "quizInProgressIndex")
    }

    private func clearSavedProgress() {
        UserDefaults.standard.removeObject(forKey: "quizInProgressAnswers")
        UserDefaults.standard.removeObject(forKey: "quizInProgressIndex")
    }

    // MARK: - Answer Management
    func answerQuestion(_ questionId: UUID, answer: String) {
        answers[questionId] = answer.trimmingCharacters(in: .whitespacesAndNewlines)
        saveProgress() // Save after each answer
    }

    func updateCurrentAnswer(_ answer: String) {
        guard let question = currentQuestion else { return }
        answerQuestion(question.id, answer: answer)
    }

    // MARK: - Navigation
    func nextQuestion() {
        guard currentQuestionIndex < questions.count - 1 else { return }
        currentQuestionIndex += 1
        saveProgress() // Save navigation progress
    }

    func previousQuestion() {
        guard currentQuestionIndex > 0 else { return }
        currentQuestionIndex -= 1
        saveProgress() // Save navigation progress
    }

    func skipCurrentQuestion() {
        // Save empty answer
        if let question = currentQuestion {
            answers[question.id] = ""
        }
        nextQuestion()
    }

    // MARK: - Validation
    func canProceed() -> Bool {
        let answer = currentAnswer.trimmingCharacters(in: .whitespacesAndNewlines)
        return answer.count >= 3 || answer.isEmpty // Allow empty (skip) or valid answer
    }

    func validateAnswer(_ answer: String) -> Bool {
        let trimmed = answer.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.count >= 3 && trimmed.count <= 200
    }

    // MARK: - Quiz Submission
    func submitQuiz() async throws {
        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        // Filter out empty answers
        let validAnswers = answers.filter { !$0.value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

        // If no answers provided, just complete onboarding
        guard !validAnswers.isEmpty else {
            markQuizCompleted()
            isCompleted = true
            trackQuizCompleted(tasksCreated: 0)
            return
        }

        // Create tasks from quiz answers
        var createdTaskCount = 0
        var failedTaskCount = 0

        for question in questions {
            guard let answer = answers[question.id],
                  !answer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                continue
            }

            let trimmedAnswer = answer.trimmingCharacters(in: .whitespacesAndNewlines)
            let finalTitle = trimmedAnswer.count > 200
                ? String(trimmedAnswer.prefix(200))
                : trimmedAnswer

            do {
                _ = try await taskService.createTask(
                    title: finalTitle,
                    category: question.category.rawValue,
                    isFocus: true,
                    priorityOrder: question.order
                )
                createdTaskCount += 1
            } catch {
                print("⚠️ Failed to create task for question \(question.order): \(error)")
                failedTaskCount += 1
            }
        }

        // Handle errors if any tasks failed
        if failedTaskCount > 0 && createdTaskCount == 0 {
            // All tasks failed
            errorMessage = "Failed to create your tasks. Please try again."
            throw QuizError.taskCreationFailed(failedTaskCount)
        } else if failedTaskCount > 0 {
            // Some tasks failed, but some succeeded
            print("⚠️ \(failedTaskCount) task(s) failed to create, but \(createdTaskCount) succeeded")
        }

        // Mark quiz as completed
        markQuizCompleted()
        clearSavedProgress() // Clear saved progress on completion
        isCompleted = true
        trackQuizCompleted(tasksCreated: createdTaskCount)
    }

    // MARK: - Completion State
    private func markQuizCompleted() {
        UserDefaults.standard.set(true, forKey: "hasCompletedQuiz")
        UserDefaults.standard.set(Date(), forKey: "quizCompletedAt")
    }

    // MARK: - Analytics (placeholder for Task 9)
    func trackQuizStarted() {
        // Analytics tracking will be added in Task 9
        print("📊 Quiz started")
    }

    func trackQuestionAnswered(questionId: UUID) {
        // Analytics tracking will be added in Task 9
        print("📊 Question answered: \(questionId)")
    }

    func trackQuestionSkipped(questionId: UUID) {
        // Analytics tracking will be added in Task 9
        print("📊 Question skipped: \(questionId)")
    }

    func trackQuizCompleted(tasksCreated: Int) {
        // Analytics tracking will be added in Task 9
        print("📊 Quiz completed - \(tasksCreated) tasks created")
    }
}
