import Foundation
import Foundation
import Supabase
import Clerk
import Combine
import AuthenticationServices

class AuthService: AuthServiceProtocol, ObservableObject {
    private let clerk = Clerk.shared
    private let supabase: SupabaseClient
    private let bypassAuth = Config.bypassAuth

    @Published private(set) var currentUser: User?
    @Published private(set) var isAuthenticated: Bool = false

    private lazy var mockUser: User = User(
        id: "mock-user-id",
        email: "mock@local.test",
        firstName: "Mock",
        lastName: "User",
        createdAt: Date(),
        updatedAt: Date()
    )

    init(supabase: SupabaseClient) {
        self.supabase = supabase

        if bypassAuth {
            currentUser = mockUser
            isAuthenticated = true
        }
    }

    // MARK: - Authentication Methods

    func signUp(email: String, password: String) async throws -> User {
        if bypassAuth { return mockUser }
        throw AuthError.oauthProviderError("Clerk auth is disabled (bypass mode off)")
    }

    func signIn(email: String, password: String) async throws -> User {
        if bypassAuth { return mockUser }
        throw AuthError.oauthProviderError("Clerk auth is disabled (bypass mode off)")
    }

    func signOut() async throws {
        if bypassAuth {
            await MainActor.run {
                self.currentUser = nil
                self.isAuthenticated = false
            }
            return
        }
        await MainActor.run {
            self.currentUser = nil
            self.isAuthenticated = false
        }
    }

    func signInWithApple(idToken: String, rawNonce: String?) async throws -> User {
        if bypassAuth { return mockUser }
        throw AuthError.oauthProviderError("Apple Sign-In is disabled while Clerk bypass is off")
    }

    func signInWithGoogle() async throws -> User {
        if bypassAuth { return mockUser }
        throw AuthError.oauthProviderError("Google Sign-In is disabled while Clerk bypass is off")
    }

    // MARK: - Session Management

    func getCurrentUser() async throws -> User? {
        if bypassAuth { return mockUser }
        return currentUser
    }

    func getSession() async throws -> Supabase.Session? {
        return nil
    }

    func restoreSession() async throws -> User? {
        if bypassAuth { return mockUser }
        return currentUser
    }
}
