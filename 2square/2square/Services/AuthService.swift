import Foundation
import Supabase
import Combine
import AuthenticationServices

class AuthService: AuthServiceProtocol, ObservableObject {
    private let supabase: SupabaseClient

    @Published private(set) var currentUser: User?
    @Published private(set) var isAuthenticated: Bool = false

    init(supabase: SupabaseClient) {
        self.supabase = supabase
    }

    // MARK: - Authentication Methods

    func signUp(email: String, password: String) async throws -> User {
        do {
            let response = try await supabase.auth.signUp(email: email, password: password)
            let user = try mapSupabaseUser(response.user)

            await MainActor.run {
                self.currentUser = user
                self.isAuthenticated = true
            }

            // Session is automatically saved by Supabase SDK
            return user
        } catch {
            throw mapSupabaseError(error)
        }
    }

    func signIn(email: String, password: String) async throws -> User {
        do {
            let session = try await supabase.auth.signIn(email: email, password: password)
            let user = try mapSupabaseUser(session.user)

            await MainActor.run {
                self.currentUser = user
                self.isAuthenticated = true
            }

            // Session is automatically saved by Supabase SDK
            return user
        } catch {
            throw mapSupabaseError(error)
        }
    }

    func signOut() async throws {
        do {
            try await supabase.auth.signOut()

            await MainActor.run {
                self.currentUser = nil
                self.isAuthenticated = false
            }

            // Clear session from Keychain
            clearSession()
        } catch {
            throw mapSupabaseError(error)
        }
    }

    func signInWithApple(idToken: String, rawNonce: String?) async throws -> User {
        do {
            let session = try await supabase.auth.signInWithIdToken(
                credentials: .init(
                    provider: .apple,
                    idToken: idToken,
                    nonce: rawNonce // Supabase SDK expects raw nonce if available
                )
            )
            let user = try mapSupabaseUser(session.user)

            await MainActor.run {
                self.currentUser = user
                self.isAuthenticated = true
            }
            return user
        } catch {
            throw mapSupabaseError(error)
        }
    }

    func signInWithGoogle() async throws -> User {
        do {
            let session = try await supabase.auth.signInWithOAuth(provider: .google)
            let user = try mapSupabaseUser(session.user)

            await MainActor.run {
                self.currentUser = user
                self.isAuthenticated = true
            }
            return user
        } catch {
            throw mapSupabaseError(error)
        }
    }

    // MARK: - Session Management

    func getCurrentUser() async throws -> User? {
        do {
            let supabaseUser = try await supabase.auth.user()
            return try mapSupabaseUser(supabaseUser)
        } catch {
            // If no user is logged in, return nil instead of throwing
            return nil
        }
    }

    func getSession() async throws -> Session? {
        do {
            // In Supabase SDK 2.x, session is a property that throws if accessed
            let session = try await supabase.auth.session
            return session
        } catch {
            // If no session exists, return nil
            return nil
        }
    }

    func restoreSession() async throws -> User? {
        do {
            // Supabase SDK automatically restores session from storage
            let session = try await supabase.auth.session
            let user = try mapSupabaseUser(session.user)

            await MainActor.run {
                self.currentUser = user
                self.isAuthenticated = true
            }

            return user
        } catch {
            // If session restore fails, clear auth state
            await MainActor.run {
                self.currentUser = nil
                self.isAuthenticated = false
            }
            // Return nil instead of throwing for session restore
            return nil
        }
    }

    // MARK: - Private Helper Methods

    private func mapSupabaseUser(_ supabaseUser: Supabase.User) throws -> User {
        // Email might be optional in Supabase.User, provide default
        let email = supabaseUser.email ?? ""

        return User(
            id: supabaseUser.id,
            email: email,
            createdAt: supabaseUser.createdAt,
            updatedAt: supabaseUser.updatedAt
        )
    }

    private func mapSupabaseError(_ error: Error) -> AuthError {
        // Map Supabase errors to custom AuthError
        let errorMessage = error.localizedDescription.lowercased()

        if errorMessage.contains("invalid") || errorMessage.contains("credentials") || errorMessage.contains("password") {
            return .invalidCredentials
        } else if errorMessage.contains("already") || errorMessage.contains("exists") {
            return .emailAlreadyExists
        } else if errorMessage.contains("weak") || errorMessage.contains("password") {
            return .weakPassword
        } else if errorMessage.contains("network") || errorMessage.contains("connection") {
            return .networkError(error)
        } else if errorMessage.contains("expired") {
            return .sessionExpired
        } else {
            return .unknown(error)
        }
    }

    private func saveSession(_ session: Session) throws {
        // Supabase SDK automatically persists session to iOS Keychain
        // No additional action needed for basic implementation
    }

    private func clearSession() {
        // Supabase SDK automatically clears session from Keychain on signOut
        // No additional action needed for basic implementation
    }
}

