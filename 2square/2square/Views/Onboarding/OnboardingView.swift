import SwiftUI
import UIKit

/// Main onboarding container with multi-page flow (v3.0 - 8 slides)
struct OnboardingView: View {
    @Environment(\.colorScheme) private var colorScheme
    @StateObject private var viewModel: OnboardingViewModel
    @StateObject private var quizViewModel: QuizViewModel
    @State private var selectedGoals: Set<String> = []
    @State private var selectedTaskTypes: Set<String> = []
    let onComplete: () -> Void

    init(taskService: TaskServiceProtocol, onComplete: @escaping () -> Void) {
        self.onComplete = onComplete
        _viewModel = StateObject(wrappedValue: OnboardingViewModel(onComplete: onComplete))
        _quizViewModel = StateObject(wrappedValue: QuizViewModel(taskService: taskService))
    }

    var body: some View {
        ZStack {
            // Subtle gradient background
            LinearGradient(
                colors: [Color(.systemBackground), Color(.secondarySystemBackground)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            if quizViewModel.isCompleted {
                CompletionScreen(onComplete: {
                    viewModel.completeOnboarding()
                })
                .transition(.opacity)
            } else {
                TabView(selection: $viewModel.currentPage) {
                    // 0: Hero Welcome
                    OnboardingHeroView()
                        .environmentObject(viewModel)
                        .tag(0)

                    // 1: Before/After
                    BeforeAfterView(onNext: viewModel.nextPage)
                        .tag(1)

                    // 2: Quiz 1 - Goals
                    QuizGoalsView(selectedGoals: $selectedGoals, onNext: viewModel.nextPage)
                        .tag(2)

                    // 3: Quiz 2 - Task Types
                    QuizTaskTypesView(selectedTypes: $selectedTaskTypes, onNext: viewModel.nextPage)
                        .tag(3)

                    // 4: Brain Dump Demo
                    BrainDumpDemoView(onNext: viewModel.nextPage)
                        .tag(4)

                    // 5: Triage Demo
                    TriageDemoView(viewModel: viewModel)
                        .tag(5)

                    // 6: App Structure Overview
                    AppOverviewView(onNext: viewModel.nextPage)
                        .tag(6)

                    // 7: Final CTA + Pro Tease (no text inputs)
                    FinalCTAView(onFinish: {
                        withAnimation(.interactiveSpring(response: 0.5, dampingFraction: 0.85)) {
                            quizViewModel.isCompleted = true
                        }
                    })
                    .tag(7)
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .indexViewStyle(.page(backgroundDisplayMode: .always))
                .animation(.interactiveSpring(response: 0.55, dampingFraction: 0.85), value: viewModel.currentPage)
                .onAppear {
                    UIPageControl.appearance().currentPageIndicatorTintColor = UIColor(Color(hex: "007AFF"))
                    UIPageControl.appearance().pageIndicatorTintColor = UIColor(Color.primary.opacity(0.15))
                }
                .edgesIgnoringSafeArea(.bottom)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: quizViewModel.isCompleted)
    }
}



// MARK: - Slide 1: Hero Welcome
struct OnboardingHeroView: View {
    @EnvironmentObject var viewModel: OnboardingViewModel

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 60)

            // App icon / illustration
            Image(systemName: "checkmark.square.fill")
                .font(.system(size: 80))
                .foregroundStyle(Color(hex: "007AFF"))
                .padding(24)
                .background(
                    Circle()
                        .fill(.ultraThinMaterial)
                        .background(Circle().fill(Color(.systemBackground).opacity(0.7)))
                        .shadow(color: .black.opacity(0.08), radius: 20, y: 10)
                )

            VStack(spacing: 12) {
                Text("Lead with focus")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.primary)

                Text("Founder-grade triage for CEOs, freelancers, and independent thinkers. Ship the one move that moves revenue today.")
                    .font(.system(size: 17))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 32)

            Spacer()

            BlackCTA(title: "Enter the flow", action: viewModel.nextPage)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }
    }
}

// MARK: - Slide 2: Before/After
struct BeforeAfterView: View {
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 40)

            Text("Chaos vs clarity for independent leaders")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundColor(.primary)
                .padding(.horizontal, 32)

            VStack(spacing: 16) {
                // Before card
                WhiteCard {
                    HStack(spacing: 12) {
                        Text("Before")
                            .font(.headline)
                            .foregroundColor(.primary)
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.red)
                        Spacer()
                    }
                    HStack(spacing: 8) {
                        Image(systemName: "person.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.secondary)
                        VStack(alignment: .leading, spacing: 4) {
                            Text("15 tasks \"in progress\"")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text("No clear ship date")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                    .padding(.top, 8)
                }

                // After card
                WhiteCard {
                    HStack(spacing: 12) {
                        Text("After")
                            .font(.headline)
                            .foregroundColor(.primary)
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(Color(hex: "34C759"))
                        Spacer()
                    }
                    HStack(spacing: 8) {
                        Image(systemName: "person.fill")
                            .font(.system(size: 40))
                            .foregroundColor(Color(hex: "007AFF"))
                        VStack(alignment: .leading, spacing: 4) {
                            Text("1 mission-critical task")
                                .font(.subheadline)
                                .foregroundColor(.primary)
                            Text("Shipped today")
                                .font(.caption)
                                .foregroundColor(Color(hex: "34C759"))
                        }
                        Spacer()
                    }
                    .padding(.top, 8)
                }
            }
            .padding(.horizontal, 24)

            Spacer()

            BlackCTA(title: "Show me how", action: onNext)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }

    }
}
// MARK: - Slide 3: Quiz 1 - Goals
struct QuizGoalsView: View {
    @Binding var selectedGoals: Set<String>
    let onNext: () -> Void

    private let options = [
        "Ship revenue-moving tasks today",
        "Keep clients updated without chasing",
        "Billable hours logged automatically",
        "Capture ideas fast — zero inbox"
    ]

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 60)

            Text("What matters most right now?")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundColor(.primary)
                .padding(.horizontal, 32)

            VStack(spacing: 12) {
                ForEach(options, id: \.self) { option in
                    PillButton(
                        title: option,
                        isSelected: selectedGoals.contains(option)
                    ) {
                        if selectedGoals.contains(option) {
                            selectedGoals.remove(option)
                        } else {
                            selectedGoals.insert(option)
                        }
                    }
                }
            }
            .padding(.horizontal, 24)

            Spacer()

            BlackCTA(title: "Next", action: onNext)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }
    }
}

// MARK: - Slide 4: Quiz 2 - Task Types
struct QuizTaskTypesView: View {
    @Binding var selectedTypes: Set<String>
    let onNext: () -> Void

    private let options = [
        "Client deliverables & proposals",
        "Company-building (hiring, strategy)",
        "Deep work sessions with timer"
    ]

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 60)

            Text("What tasks dominate your week?")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundColor(.primary)
                .padding(.horizontal, 32)

            Text("Helps AI auto-triage your work")
                .font(.system(size: 15))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            VStack(spacing: 12) {
                ForEach(options, id: \.self) { option in
                    PillButton(
                        title: option,
                        isSelected: selectedTypes.contains(option)
                    ) {
                        if selectedTypes.contains(option) {
                            selectedTypes.remove(option)
                        } else {
                            selectedTypes.insert(option)
                        }
                    }
                }
            }
            .padding(.horizontal, 24)

            Spacer()

            BlackCTA(title: "Next", action: onNext)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }
    }
}

// MARK: - Slide 5: Brain Dump Demo
struct BrainDumpDemoView: View {
    let onNext: () -> Void
    @State private var animationPhase = 0
    @State private var showTasks = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 40)

            Text("Dump your brain, we'll triage it")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundColor(.primary)
                .padding(.horizontal, 32)

            WhiteCard {
                VStack(spacing: 16) {
                    // Microphone button
                    Button(action: startDemo) {
                        ZStack {
                            Circle()
                                .fill(animationPhase > 0 ? Color(hex: "FF3B30") : Color(hex: "007AFF"))
                                .frame(width: 70, height: 70)
                                .scaleEffect(animationPhase == 1 ? 1.1 : 1.0)
                                .animation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true), value: animationPhase)

                            Image(systemName: animationPhase > 0 ? "waveform" : "mic.fill")
                                .font(.system(size: 28))
                                .foregroundColor(.white)
                        }
                    }
                    .disabled(animationPhase > 0)

                    if animationPhase >= 2 {
                        Text("\"Investor update, client follow-up, next sprint scope\"")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .italic()
                            .transition(.opacity.combined(with: .move(edge: .bottom)))
                    }

                    if animationPhase >= 3 {
                        HStack(spacing: 8) {
                            ProgressView()
                                .scaleEffect(0.8)
                            Text("AI organizing...")
                                .font(.caption)
                                .foregroundColor(Color(hex: "007AFF"))
                        }
                        .transition(.opacity)
                    }

                    if showTasks {
                        VStack(alignment: .leading, spacing: 8) {
                            DemoTaskItem(title: "Call mom", state: .notStarted)
                            DemoTaskItem(title: "Finish report", state: .notStarted)
                            DemoTaskItem(title: "Buy groceries", state: .notStarted)
                        }
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                    }
                }
                .padding(.vertical, 8)
            }
            .padding(.horizontal, 24)

            Text(animationPhase == 0 ? "Tap the mic to see it in action" : "")
                .font(.caption)
                .foregroundColor(.secondary)

            Spacer()

            BlackCTA(title: "Next", action: onNext)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }
        .animation(.easeInOut(duration: 0.4), value: animationPhase)
        .animation(.easeInOut(duration: 0.4), value: showTasks)
    }

    private func startDemo() {
        animationPhase = 1

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            animationPhase = 2
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            animationPhase = 3
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) {
            animationPhase = 4
            showTasks = true
        }
    }
}

private struct DemoTaskItem: View {
    let title: String
    let state: TaskState

    var body: some View {
        HStack(spacing: 12) {
            SquareCheckbox(state: state)
            Text(title)
                .font(.subheadline)
                .foregroundColor(.primary)
            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color(.secondarySystemBackground))
        .cornerRadius(8)
    }
}

// MARK: - Slide 7: App Structure Overview
struct AppOverviewView: View {
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 60)

            Text("Your system: capture, triage, execute")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundColor(.primary)
                .padding(.horizontal, 32)

            // App structure visualization
            HStack(spacing: 24) {
                AppScreenIcon(icon: "list.bullet", title: "Triage", subtitle: "1-5 active at once")
                AppScreenIcon(icon: "waveform", title: "Brain dump", subtitle: "AI organizes")
                AppScreenIcon(icon: "gearshape.fill", title: "Control", subtitle: "Your rules")
            }
            .padding(.horizontal, 24)

            Text("Founder-friendly. No overwhelm.")
                .font(.system(size: 17))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.top, 8)

            Spacer()

            BlackCTA(title: "Ready?", action: onNext)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }
    }
}

private struct AppScreenIcon: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.secondarySystemBackground))
                    .frame(width: 80, height: 80)
                    .shadow(color: .black.opacity(0.05), radius: 8, y: 4)

                Image(systemName: icon)
                    .font(.system(size: 28))
                    .foregroundColor(Color(hex: "007AFF"))
            }

            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.primary)

            Text(subtitle)
                .font(.system(size: 11))
                .foregroundColor(.secondary)
        }
    }
}

// MARK: - Helpers

/// Black CTA button (new design system)
struct BlackCTA: View {
    let title: String
    var enabled: Bool = true
    let action: () -> Void
    @Environment(\.colorScheme) private var colorScheme
    @State private var isPressed: Bool = false

    var body: some View {
        Button(action: { if enabled { action() } }) {
            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .foregroundColor(.white)
                .background(glassBackground)
                .shadow(color: Color(hex: "007AFF").opacity(colorScheme == .dark ? 0.35 : 0.18), radius: 16, y: 8)
                .scaleEffect(isPressed ? 0.94 : 1.0)
                .opacity(isPressed ? 0.85 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isPressed)
        }
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
        .disabled(!enabled)
    }

    private var accentGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "0A84FF"), Color(hex: "007AFF")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    private var glassBackground: some View {
        RoundedRectangle(cornerRadius: 14)
            .fill(Color(hex: "007AFF").opacity(enabled ? 0.92 : 0.45))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .fill(accentGradient)
                    .opacity(enabled ? 0.9 : 0)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .fill(.ultraThinMaterial)
                    .opacity(0.45)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.white.opacity(colorScheme == .dark ? 0.25 : 0.4), lineWidth: 0.8)
            )
    }
}

/// Legacy gradient CTA (kept for compatibility)
struct PrimaryCTA: View {
    let title: String
    var enabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: { if enabled { action() } }) {
            Text(title)
                .font(.headline.weight(.semibold))
                .frame(maxWidth: .infinity)
                .padding()
                .background(enabled ? Color(hex: "007AFF") : Color.gray.opacity(0.3))
                .foregroundStyle(.white)
                .cornerRadius(14)
        }
        .disabled(!enabled)
    }
}

/// White card container
struct WhiteCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            content
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.ultraThinMaterial)
        .background(Color(.secondarySystemBackground).opacity(0.75))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 10, y: 4)
    }
}

/// Pill button for quiz options
struct PillButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    @Environment(\.colorScheme) private var colorScheme
    @State private var isPressed: Bool = false

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .foregroundColor(isSelected ? .white : Color.primary)
                .background(
                    RoundedRectangle(cornerRadius: 25)
                        .fill(Color(.secondarySystemBackground))
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .fill(accentGradient)
                                .opacity(isSelected ? 1 : 0)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(isSelected ? Color.clear : Color.gray.opacity(colorScheme == .dark ? 0.4 : 0.25), lineWidth: 1)
                        )
                )
                .cornerRadius(25)
                .scaleEffect(isPressed ? 0.98 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.75), value: isPressed)
        }
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
        .buttonStyle(.plain)
    }

    private var accentGradient: LinearGradient {
        LinearGradient(
            colors: [Color(hex: "0A84FF"), Color(hex: "007AFF")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

/// Square checkbox matching app design
struct SquareCheckbox: View {
    let state: TaskState
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 4)
                .stroke(borderColor, lineWidth: 1.5)
                .frame(width: 22, height: 22)
                .background(
                    RoundedRectangle(cornerRadius: 4)
                        .fill(checkboxFill)
                )

            if state == .completed {
                Image(systemName: "checkmark")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Color(hex: "34C759"))
            }
        }
    }

    private var checkboxFill: Color {
        switch state {
        case .notStarted:
            return Color(.systemBackground).opacity(colorScheme == .dark ? 0.2 : 0.8)
        case .inProgress:
            return Color(hex: "007AFF").opacity(0.18)
        case .completed:
            return Color(.systemBackground)
        }
    }

    private var borderColor: Color {
        switch state {
        case .notStarted:
            return Color.gray.opacity(colorScheme == .dark ? 0.5 : 0.35)
        case .inProgress:
            return Color(hex: "007AFF").opacity(0.7)
        case .completed:
            return Color(hex: "34C759").opacity(0.8)
        }
    }
}

// MARK: - Final CTA (no text inputs)
private struct FinalCTAView: View {
    let onFinish: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 60)

            Text("Ready to run the Triage way?")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundColor(.primary)
                .padding(.horizontal, 32)

            VStack(spacing: 12) {
                featureRow(icon: "bolt.fill", title: "Stay ruthless", subtitle: "Only 1-5 active tasks at once")
                featureRow(icon: "clock.badge.checkmark", title: "Billable-ready", subtitle: "Time auto-tracked for clients")
                featureRow(icon: "bubble.left.and.bubble.right.fill", title: "Client updates", subtitle: "One tap status for stakeholders")
            }
            .padding(.horizontal, 24)

            ProTeaseBanner()
                .padding(.horizontal, 24)

            Spacer()

            BlackCTA(title: "I'm in", action: onFinish)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
        }
    }

    private func featureRow(icon: String, title: String, subtitle: String) -> some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color(hex: "007AFF").opacity(0.12))
                    .frame(width: 40, height: 40)
                Image(systemName: icon)
                    .foregroundColor(Color(hex: "007AFF"))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding(14)
        .background(Color(.secondarySystemBackground))
        .cornerRadius(14)
    }
}

// MARK: - Pro Tease Banner
private struct ProTeaseBanner: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "star.fill")
                .foregroundColor(Color(hex: "FFD700"))
                .font(.system(size: 16))

            VStack(alignment: .leading, spacing: 2) {
                Text("Unlock Pro")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.primary)
                Text("Unlimited lists & custom themes")
                    .font(.system(size: 12))
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text("Learn more")
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color(hex: "007AFF"))
        }
        .padding(12)
        .background(.ultraThinMaterial)
        .background(Color(hex: "FFF8E1").opacity(0.9))
        .cornerRadius(12)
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
