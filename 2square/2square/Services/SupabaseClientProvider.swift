//
//  SupabaseClientProvider.swift
//  2square
//
//  Created by AI Dev Agent on 27/12/2025.
//

import Foundation
import Supabase

/// Singleton provider for Supabase client
/// Ensures single Supabase client instance across the app
class SupabaseClientProvider {
    static let shared = SupabaseClientProvider()

    let client: SupabaseClient

    private init() {
        self.client = SupabaseClient(
            supabaseURL: URL(string: Config.supabaseURL)!,
            supabaseKey: Config.supabaseAnonKey
        )
    }
}
