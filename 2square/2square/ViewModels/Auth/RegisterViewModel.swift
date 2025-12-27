import Foundation
import Combine
import AuthenticationServices
import CryptoKit // For nonce generation
import UIKit // For UIApplication.shared.windows

@MainActor
class RegisterViewModel: NSObject, ObservableObject { // Inherit from NSObject
    @Published var email = ""
    @Published var password = ""
    @Published var confirmPassword = ""
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let authService: AuthServiceProtocol
    
    private var currentNonce: String?
    private var appleSignInContinuation: CheckedContinuation<ASAuthorizationAppleIDCredential, Error>? // Hold the continuation

    init(authService: AuthServiceProtocol) {
        self.authService = authService
        super.init() // Call super.init for NSObject
    }

    func signUp() async {
        // Input validation
        guard isValidEmail(email) else {
            errorMessage = "Please enter a valid email address."
            return
        }

        guard isStrongPassword(password) else {
            errorMessage = "Password must be at least 6 characters long."
            return
        }

        guard password == confirmPassword else {
            errorMessage = "Passwords do not match."
            return
        }

        isLoading = true
        errorMessage = nil

        do {
            _ = try await authService.signUp(email: email, password: password)
            // AuthService handles isAuthenticated state
        } catch let error as AuthError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = "An unexpected error occurred. Please try again."
        }

        isLoading = false
    }

    func signUpWithApple() async {
        isLoading = true
        errorMessage = nil

        do {
            let nonce = generateRandomNonceString()
            currentNonce = nonce

            let request = ASAuthorizationAppleIDProvider().createRequest()
            request.requestedScopes = [.fullName, .email]
            request.nonce = sha256(nonce) // Hash the nonce for the request

            let controller = ASAuthorizationController(authorizationRequests: [request])
            controller.delegate = self
            controller.presentationContextProvider = self
            controller.performRequests()

            // Wait for the delegate to call the continuation
            let credential = try await withCheckedThrowingContinuation { continuation in
                self.appleSignInContinuation = continuation
            }

            // Exchange credential with Supabase
            _ = try await authService.signInWithApple(
                idToken: String(data: credential.identityToken!, encoding: .utf8)!,
                rawNonce: currentNonce
            )

            // Clear nonce after successful use
            currentNonce = nil

        } catch let error as AuthError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = "An unexpected error occurred during Apple Sign-Up. Please try again."
        }

        isLoading = false
    }

    func signUpWithGoogle() async {
        isLoading = true
        errorMessage = nil

        do {
            _ = try await authService.signInWithGoogle() // Uses the same sign-in flow for Google
        } catch let error as AuthError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = "An unexpected error occurred during Google Sign-Up. Please try again."
        }

        isLoading = false
    }

    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }

    private func isStrongPassword(_ password: String) -> Bool {
        return password.count >= 6
    }
    
    // MARK: - Nonce generation for Apple Sign-Up
    private func generateRandomNonceString(length: Int = 32) -> String {
        precondition(length > 0)
        let charset: [Character] =
            Array("0123456789ABCDEFGHIJKLMNOPQRSTUVWXZYabcdefghijklmnopqrstuvwxy")
        var result = ""
        var remainingLength = length

        while remainingLength > 0 {
            let randoms: [UInt8] = (0 ..< 16).map { _ in
                var random: UInt8 = 0
                let errorCode = SecRandomCopyBytes(kSecRandomDefault, 1, &random)
                if errorCode != errSecSuccess {
                    fatalError("Unable to generate nonce. SecRandomCopyBytes failed with OSStatus \(errorCode)")
                }
                return random
            }

            randoms.forEach { random in
                if remainingLength == 0 {
                    return
                }

                if random < charset.count {
                    result.append(charset[Int(random)])
                    remainingLength -= 1
                }
            }
        }

        return result
    }

    private func sha256(_ input: String) -> String {
        let inputData = Data(input.utf8)
        let hashedData = SHA256.hash(data: inputData)
        let hashString = hashedData.compactMap {
            String(format: "%02x", $0)
        }.joined()

        return hashString
    }
}

// MARK: - ASAuthorizationControllerDelegate
extension RegisterViewModel: ASAuthorizationControllerDelegate {
    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        guard let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential else {
            appleSignInContinuation?.resume(throwing: AuthError.oauthProviderError("Apple ID credential missing."))
            return
        }
        appleSignInContinuation?.resume(returning: appleIDCredential)
    }

    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        // Map common errors to AuthError
        if let authError = error as? ASAuthorizationError, authError.code == .canceled {
            appleSignInContinuation?.resume(throwing: AuthError.userCancelled)
        } else {
            appleSignInContinuation?.resume(throwing: AuthError.oauthProviderError(error.localizedDescription))
        }
    }
}

// MARK: - ASAuthorizationControllerPresentationContextProviding
extension RegisterViewModel: ASAuthorizationControllerPresentationContextProviding {
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        // Find the first active UIWindowScene and return its key window
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            if let window = windowScene.windows.first(where: { $0.isKeyWindow }) {
                return window
            }
        }
        fatalError("No window available for Apple Sign Up presentation context.")
    }
}
