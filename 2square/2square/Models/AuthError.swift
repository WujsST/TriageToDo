import Foundation

/// Custom authentication error types with user-friendly messages
enum AuthError: LocalizedError {
    case invalidCredentials
    case emailAlreadyExists
    case weakPassword
    case networkError(Error)
    case userCancelled
    case oauthProviderError(String)
    case sessionExpired
    case emailVerificationRequired
    case unknown(Error)

    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "Invalid email or password. Please try again."
        case .emailAlreadyExists:
            return "An account with this email already exists."
        case .weakPassword:
            return "Password must be at least 6 characters."
        case .networkError:
            return "Network error. Please check your connection."
        case .userCancelled:
            return nil // Don't show error if user cancelled
        case .oauthProviderError(let message):
            return "Authentication failed: \(message)"
        case .sessionExpired:
            return "Your session has expired. Please sign in again."
        case .emailVerificationRequired:
            return "Please verify your email address to continue."
        case .unknown:
            return "An unexpected error occurred. Please try again."
        }
    }
}
