//
//  ContentView.swift
//  2square
//
//  Created by Dawid Stępień on 05/12/2025.
//

import SwiftUI
import Supabase

struct ContentView: View {
    @EnvironmentObject var authService: AuthService
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    @StateObject private var timeTrackingService: TimeTrackingService
    private let taskService: TaskServiceProtocol

    init() {
        let timeTrackingService = TimeTrackingService()
        _timeTrackingService = StateObject(wrappedValue: timeTrackingService)
        // Initialize TaskService with dependencies
        let taskRepository = TaskRepository()
        let supabase = SupabaseClientProvider.shared.client
        let authService = AuthService(supabase: supabase)
        self.taskService = TaskService(
            taskRepository: taskRepository,
            authService: authService,
            timeTrackingService: timeTrackingService
        )
    }

    var body: some View {
        Group {
            if authService.isAuthenticated {
                // User is logged in
                if hasCompletedOnboarding {
                    // Returning user → Main app (Focus View)
                    FocusView(taskService: taskService, timeTrackingService: timeTrackingService)
                        .transition(.opacity)
                } else {
                    // First-time user → Onboarding
                    OnboardingView(
                        taskService: taskService,
                        onComplete: {
                            hasCompletedOnboarding = true
                        }
                    )
                    .transition(.slide)
                }
            } else {
                // User not logged in → Auth screens
                AuthenticationView(authService: authService)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: authService.isAuthenticated)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(AuthService(supabase: SupabaseClient(
                supabaseURL: URL(string: Config.supabaseURL)!,
                supabaseKey: Config.supabaseAnonKey
            )))
    }
}
