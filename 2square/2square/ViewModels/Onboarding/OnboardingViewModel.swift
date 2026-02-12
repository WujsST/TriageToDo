import Combine
import SwiftUI
import Supabase

/// Task 6: Create OnboardingViewModel (AC: #1, #2, #3, #4)
@MainActor
class OnboardingViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var currentPage: Int = 0
    @Published var videoHasPlayed: Bool = false
    @AppStorage("hasCompletedOnboarding") var hasCompletedOnboarding: Bool = false

    // Tooltip tracking - which tooltips have been shown
    @AppStorage("tooltipNotStarted") private var tooltipNotStartedShown: Bool = false
    @AppStorage("tooltipInProgress") private var tooltipInProgressShown: Bool = false
    @AppStorage("tooltipCompleted") private var tooltipCompletedShown: Bool = false

    // Closure to call when onboarding completes
    private let onComplete: () -> Void

    // Supabase client for syncing onboarding state
    private let supabase: SupabaseClient

    // MARK: - Initialization
    init(supabase: SupabaseClient? = nil, onComplete: @escaping () -> Void) {
        // Use provided client or create default
        if let supabase = supabase {
            self.supabase = supabase
        } else {
            self.supabase = SupabaseClient(
                supabaseURL: URL(string: Config.supabaseURL)!,
                supabaseKey: Config.supabaseAnonKey
            )
        }
        self.onComplete = onComplete
    }

    // MARK: - Navigation Methods
    func nextPage() {
        withAnimation(.interactiveSpring(response: 0.6, dampingFraction: 0.85, blendDuration: 0.12)) {
            currentPage += 1
        }
    }

    func completeOnboarding() {
        hasCompletedOnboarding = true

        // Sync to Supabase user metadata (async, non-blocking)
        Task {
            await syncOnboardingToSupabase()
        }

        onComplete()
    }

    // MARK: - Supabase Sync
    private func syncOnboardingToSupabase() async {
        do {
            // Update user metadata with onboarding completion
            let timestamp = ISO8601DateFormatter().string(from: Date())
            try await supabase.auth.update(
                user: UserAttributes(
                    data: [
                        "onboarding_completed": .bool(true),
                        "onboarding_completed_at": .string(timestamp)
                    ]
                )
            )
        } catch {
            // Log error but don't block user - local state is primary
            print("⚠️ Failed to sync onboarding to Supabase: \(error.localizedDescription)")
        }
    }

    // MARK: - Video Tracking
    func recordVideoPlayed() {
        videoHasPlayed = true
    }

    // MARK: - Tooltip Tracking
    func shouldShowTooltip(for state: String) -> Bool {
        switch state {
        case "notStarted":
            return !tooltipNotStartedShown
        case "inProgress":
            return !tooltipInProgressShown
        case "completed":
            return !tooltipCompletedShown
        default:
            return false
        }
    }

    func recordTooltipShown(_ tooltipId: String) {
        switch tooltipId {
        case "notStarted":
            tooltipNotStartedShown = true
        case "inProgress":
            tooltipInProgressShown = true
        case "completed":
            tooltipCompletedShown = true
        default:
            break
        }
    }
}
