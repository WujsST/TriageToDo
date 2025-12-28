//
//  QuizView.swift
//  2square
//
//  Created by Dawid Stępień on 27/12/2025.
//

import SwiftUI

/// Onboarding quiz view - creates user's first focus tasks
struct QuizView: View {
    @StateObject private var viewModel: QuizViewModel
    @State private var currentAnswerText: String = ""
    @FocusState private var isTextFieldFocused: Bool

    init(taskService: TaskServiceProtocol) {
        _viewModel = StateObject(wrappedValue: QuizViewModel(taskService: taskService))
    }

    var body: some View {
        ZStack {
            if let question = viewModel.currentQuestion {
                VStack(spacing: 24) {
                    // Progress indicator
                    ProgressView(value: viewModel.progress)
                        .tint(question.category.color)
                        .padding(.horizontal)

                    // Question counter
                    Text("\(viewModel.currentQuestionIndex + 1) of \(viewModel.questions.count)")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Spacer()

                    // Category badge
                    HStack(spacing: 8) {
                        Text(question.category.icon)
                            .font(.title)
                        Text(question.category.rawValue)
                            .font(.headline)
                            .foregroundColor(question.category.color)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(
                        Capsule()
                            .fill(question.category.color.opacity(0.15))
                    )

                    // Question text
                    Text(question.questionText)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                        .fixedSize(horizontal: false, vertical: true)

                    // Text input
                    VStack(alignment: .leading, spacing: 8) {
                        TextField("", text: $currentAnswerText, axis: .vertical)
                            .textFieldStyle(.plain)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(.systemGray6))
                            )
                            .lineLimit(1...3)
                            .focused($isTextFieldFocused)
                            .submitLabel(.done)
                            .onChange(of: currentAnswerText) { newValue in
                                viewModel.updateCurrentAnswer(newValue)
                            }
                            .overlay(
                                Group {
                                    if currentAnswerText.isEmpty {
                                        HStack {
                                            Text(question.placeholder)
                                                .foregroundColor(.secondary)
                                                .padding(.leading, 16)
                                            Spacer()
                                        }
                                        .allowsHitTesting(false)
                                    }
                                }
                            )

                        // Character count
                        HStack {
                            Spacer()
                            Text("\(currentAnswerText.count)/200")
                                .font(.caption2)
                                .foregroundColor(currentAnswerText.count > 200 ? .red : .secondary)
                        }
                    }
                    .padding(.horizontal, 32)

                    Spacer()

                    // Navigation buttons
                    VStack(spacing: 16) {
                        // Primary button (Next/Finish)
                        Button(action: handlePrimaryAction) {
                            HStack {
                                if viewModel.isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                } else {
                                    Text(viewModel.isLastQuestion ? "Finish" : "Next")
                                        .fontWeight(.semibold)
                                    Image(systemName: viewModel.isLastQuestion ? "checkmark" : "arrow.right")
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(canProceed() ? question.category.color : Color.gray)
                            )
                            .foregroundColor(.white)
                        }
                        .disabled(!canProceed() || viewModel.isLoading)

                        // Secondary actions
                        HStack(spacing: 24) {
                            // Back button
                            if !viewModel.isFirstQuestion {
                                Button(action: handleBack) {
                                    HStack(spacing: 4) {
                                        Image(systemName: "arrow.left")
                                        Text("Back")
                                    }
                                    .foregroundColor(.secondary)
                                }
                            }

                            Spacer()

                            // Skip button
                            Button(action: handleSkip) {
                                Text("Skip")
                                    .foregroundColor(.secondary)
                            }
                        }
                        .font(.subheadline)
                    }
                    .padding(.horizontal, 32)
                    .padding(.bottom, 32)
                }
                .onAppear {
                    currentAnswerText = viewModel.currentAnswer
                    isTextFieldFocused = true
                    if viewModel.currentQuestionIndex == 0 {
                        viewModel.trackQuizStarted()
                    }
                }
                .onChange(of: viewModel.currentQuestionIndex) { _ in
                    currentAnswerText = viewModel.currentAnswer
                    isTextFieldFocused = true
                }
            }

            // Error message overlay
            if let errorMessage = viewModel.errorMessage {
                VStack {
                    Spacer()
                    Text(errorMessage)
                        .padding()
                        .background(Color.red.opacity(0.9))
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding()
                }
                .transition(.move(edge: .bottom))
            }
        }
    }

    // MARK: - Helper Methods
    private func canProceed() -> Bool {
        let trimmed = currentAnswerText.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty || (trimmed.count >= 3 && trimmed.count <= 200)
    }

    private func handlePrimaryAction() {
        if viewModel.isLastQuestion {
            // Finish quiz
            Task {
                do {
                    try await viewModel.submitQuiz()
                } catch {
                    print("Quiz submission error: \(error)")
                }
            }
        } else {
            // Move to next question
            if !currentAnswerText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                viewModel.trackQuestionAnswered(questionId: viewModel.currentQuestion!.id)
            }
            viewModel.nextQuestion()
        }
    }

    private func handleBack() {
        viewModel.previousQuestion()
    }

    private func handleSkip() {
        if let questionId = viewModel.currentQuestion?.id {
            viewModel.trackQuestionSkipped(questionId: questionId)
        }
        viewModel.skipCurrentQuestion()
    }
}

// MARK: - Preview
#Preview {
    QuizView(
        taskService: TaskService(
            taskRepository: TaskRepository(),
            authService: AuthService(supabase: SupabaseClientProvider.shared.client)
        )
    )
}
