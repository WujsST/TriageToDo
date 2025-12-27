//
//  QuizQuestion.swift
//  2square
//
//  Created by Dawid Stępień on 27/12/2025.
//

import Foundation

/// Model representing a single onboarding quiz question
struct QuizQuestion: Identifiable, Equatable {
    let id: UUID
    let questionText: String
    let category: TaskCategory
    let placeholder: String
    let order: Int

    /// Predefined quiz questions for onboarding
    static let defaultQuestions: [QuizQuestion] = [
        QuizQuestion(
            id: UUID(),
            questionText: "What's one important work task you need to focus on?",
            category: .work,
            placeholder: "e.g., Finish quarterly report...",
            order: 1
        ),
        QuizQuestion(
            id: UUID(),
            questionText: "What's one personal goal you want to accomplish?",
            category: .personal,
            placeholder: "e.g., Call mom, organize closet...",
            order: 2
        ),
        QuizQuestion(
            id: UUID(),
            questionText: "What's one thing you can do for your health today?",
            category: .health,
            placeholder: "e.g., Go for a 20-min walk...",
            order: 3
        )
    ]
}
