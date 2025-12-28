import SwiftUI

/// Main onboarding container with multi-page flow including quiz
struct OnboardingView: View {
    @StateObject private var viewModel: OnboardingViewModel
    @StateObject private var quizViewModel: QuizViewModel
    let onComplete: () -> Void

    init(taskService: TaskServiceProtocol, onComplete: @escaping () -> Void) {
        self.onComplete = onComplete
        _viewModel = StateObject(wrappedValue: OnboardingViewModel(onComplete: onComplete))
        _quizViewModel = StateObject(wrappedValue: QuizViewModel(taskService: taskService))
    }

    var body: some View {
        ZStack {
            if quizViewModel.isCompleted {
                // Show completion and navigate to main app
                CompletionScreen(onComplete: {
                    viewModel.completeOnboarding()
                })
                .transition(.opacity)
            } else {
                TabView(selection: $viewModel.currentPage) {
                    // Page 1: Welcome screen
                    WelcomeScreen()
                        .environmentObject(viewModel)
                        .tag(0)

                    // Page 2: Video explainer
                    VideoExplainerScreen(viewModel: viewModel)
                        .tag(1)

                    // Page 3: Interactive Triage demo
                    TriageDemoView(viewModel: viewModel)
                        .tag(2)

                    // Page 4: Quiz - Create first tasks
                    OnboardingQuizPage(quizViewModel: quizViewModel)
                        .tag(3)
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .indexViewStyle(.page(backgroundDisplayMode: .always))
                .edgesIgnoringSafeArea(.bottom)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: quizViewModel.isCompleted)
    }
}

/// Quiz page integrated into onboarding flow
private struct OnboardingQuizPage: View {
    @ObservedObject var quizViewModel: QuizViewModel
    @State private var currentAnswerText: String = ""
    @FocusState private var isTextFieldFocused: Bool

    var body: some View {
        ZStack {
            if let question = quizViewModel.currentQuestion {
                VStack(spacing: 24) {
                    // Progress indicator
                    ProgressView(value: quizViewModel.progress)
                        .tint(question.category.color)
                        .padding(.horizontal)

                    // Question counter
                    Text("\(quizViewModel.currentQuestionIndex + 1) of \(quizViewModel.questions.count)")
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
                                quizViewModel.updateCurrentAnswer(newValue)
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
                                if quizViewModel.isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                } else {
                                    Text(quizViewModel.isLastQuestion ? "Finish" : "Next")
                                        .fontWeight(.semibold)
                                    Image(systemName: quizViewModel.isLastQuestion ? "checkmark" : "arrow.right")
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
                        .disabled(!canProceed() || quizViewModel.isLoading)

                        // Secondary actions
                        HStack(spacing: 24) {
                            // Back button
                            if !quizViewModel.isFirstQuestion {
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
                    currentAnswerText = quizViewModel.currentAnswer
                    isTextFieldFocused = true
                    if quizViewModel.currentQuestionIndex == 0 {
                        quizViewModel.trackQuizStarted()
                    }
                }
                .onChange(of: quizViewModel.currentQuestionIndex) { _ in
                    currentAnswerText = quizViewModel.currentAnswer
                    isTextFieldFocused = true
                }
            }

            // Error message overlay
            if let errorMessage = quizViewModel.errorMessage {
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
        if quizViewModel.isLastQuestion {
            // Finish quiz
            Task {
                do {
                    try await quizViewModel.submitQuiz()
                } catch {
                    print("Quiz submission error: \(error)")
                }
            }
        } else {
            // Move to next question
            if !currentAnswerText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                quizViewModel.trackQuestionAnswered(questionId: quizViewModel.currentQuestion!.id)
            }
            quizViewModel.nextQuestion()
        }
    }

    private func handleBack() {
        quizViewModel.previousQuestion()
    }

    private func handleSkip() {
        if let questionId = quizViewModel.currentQuestion?.id {
            quizViewModel.trackQuestionSkipped(questionId: questionId)
        }
        quizViewModel.skipCurrentQuestion()
    }
}

// MARK: - Preview
#Preview {
    OnboardingView(
        taskService: TaskService(
            taskRepository: TaskRepository(),
            authService: AuthService(supabase: SupabaseClientProvider.shared.client)
        ),
        onComplete: {
            print("Onboarding completed")
        }
    )
}
