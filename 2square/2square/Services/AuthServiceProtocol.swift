import Foundation
import Supabase

protocol AuthServiceProtocol {
    // Authentication methods
    func signUp(email: String, password: String) async throws -> User
    func signIn(email: String, password: String) async throws -> User
    func signInWithApple(idToken: String, rawNonce: String?) async throws -> User
    func signInWithGoogle() async throws -> User
    func signOut() async throws

    // Session management
    func getCurrentUser() async throws -> User?
    func getSession() async throws -> Supabase.Session?
    func restoreSession() async throws -> User?

    // Published properties
    var currentUser: User? { get }
    var isAuthenticated: Bool { get }
}
