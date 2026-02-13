//
//  ContentView.swift
//  2square
//
//  Created by Dawid Stępień on 05/12/2025.
//

import SwiftUI
import Supabase
import Clerk

struct ContentView: View {
    @Environment(\.clerk) private var clerk
    @ObservedObject private var authService: AuthService
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    @StateObject private var timeTrackingService: TimeTrackingService
    @StateObject private var taskService: TaskService

    init(authService: AuthService) {
        _authService = ObservedObject(wrappedValue: authService)

        let taskRepository = TaskRepository()
        let sharedTimeTracking = TimeTrackingService()

        _timeTrackingService = StateObject(wrappedValue: sharedTimeTracking)
        _taskService = StateObject(wrappedValue: TaskService(
            taskRepository: taskRepository,
            authService: authService,
            timeTrackingService: sharedTimeTracking
        ))
    }

    private var isAuthenticated: Bool {
        if Config.bypassAuth { return true }
        return authService.isAuthenticated || clerk.user != nil
    }

    var body: some View {
        Group {
            if isAuthenticated {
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
                // User not logged in → Clerk Auth UI
                ClerkAuthView()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: isAuthenticated)
    }
}

// Clerk Authentication View
struct ClerkAuthView: View {
    @State private var authIsPresented = true

    var body: some View {
        ZStack {
            // Background
            Color(uiColor: .systemBackground)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                // App Logo/Name
                VStack(spacing: 8) {
                    Image(systemName: "square.grid.2x2")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)

                    Text("2square")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                }
                .padding(.bottom, 40)

                Text("Welcome")
                    .font(.title2)
                    .foregroundColor(.secondary)
            }
        }
        .sheet(isPresented: $authIsPresented) {
            AuthView()  // Clerk's prebuilt authentication view
                .interactiveDismissDisabled() // Prevent dismissing without auth
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        let supabase = SupabaseClient(
            supabaseURL: URL(string: Config.supabaseURL)!,
            supabaseKey: Config.supabaseAnonKey
        )
        let authService = AuthService(supabase: supabase)

        ContentView(authService: authService)
            .environment(\.clerk, Clerk.shared)
            .environmentObject(authService)
    }
}
