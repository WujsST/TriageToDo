//
//  _squareApp.swift
//  2square
//
//  Created by Dawid Stępień on 05/12/2025.
//

import SwiftUI
import Supabase

@main
struct _squareApp: App {
    let supabase: SupabaseClient
    var authService: AuthService

    init() {
        // Validate configuration on startup
        Config.validate()

        // Initialize Supabase client
        self.supabase = SupabaseClient(
            supabaseURL: URL(string: Config.supabaseURL)!,
            supabaseKey: Config.supabaseAnonKey
        )

        // Initialize AuthService
        let service = AuthService(supabase: supabase)
        self.authService = service

        // Restore session if exists (check if user is already logged in)
        Task {
            _ = try? await service.restoreSession()
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authService)
                .onOpenURL { url in
                    // Handle deep links from email confirmation
                    Task {
                        do {
                            try await supabase.auth.session(from: url)
                            // This will automatically update authService.isAuthenticated
                        } catch {
                            print("Failed to handle auth callback: \(error.localizedDescription)")
                        }
                    }
                }
        }
    }
}

