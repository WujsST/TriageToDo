//
//  _squareApp.swift
//  2square
//
//  Created by Dawid Stępień on 05/12/2025.
//

import SwiftUI
import Supabase
import Clerk

@main
struct _squareApp: App {
    @State private var clerk = Clerk.shared
    let supabase: SupabaseClient
    @StateObject private var authService: AuthService

    init() {
        // Validate configuration on startup
        Config.validate()

        #if DEBUG
        let envKey = ProcessInfo.processInfo.environment["OPENAI_API_KEY"]
        let plistKey = Bundle.main.infoDictionary?["OPENAI_API_KEY"] as? String
        print("OPENAI_API_KEY env set: \(envKey != nil && !(envKey ?? "").isEmpty)")
        print("OPENAI_API_KEY plist set: \(plistKey != nil && plistKey != "$(OPENAI_API_KEY)")")
        #endif

        // Initialize Supabase client (for database only, not auth)
        let supabaseClient = SupabaseClient(
            supabaseURL: URL(string: Config.supabaseURL)!,
            supabaseKey: Config.supabaseAnonKey
        )
        self.supabase = supabaseClient

        // Initialize AuthService with Clerk
        _authService = StateObject(wrappedValue: AuthService(supabase: supabaseClient))
    }

    var body: some Scene {
        WindowGroup {
            ContentView(authService: authService)
                .environment(\.clerk, clerk)
                .environmentObject(authService)
                .task {
                    guard !Config.bypassAuth else { return }

                    clerk.configure(publishableKey: Config.clerkPublishableKey)
                    do {
                        try await clerk.load()
                        print("✅ Clerk loaded successfully")
                    } catch {
                        print("❌ Failed to load Clerk: \(error.localizedDescription)")
                    }
                }
        }
    }
}

