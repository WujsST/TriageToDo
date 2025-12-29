# Story 2.1: User Authentication Views

Status: ready-for-dev

## Story

As a new user,
I want clean and simple views for signing up and logging in,
so that I can easily create an account or access my existing one.

## Acceptance Criteria

1. **Given** I am a new or returning user, **when** I open the app, **then** I am presented with `LoginView` and `RegisterView` SwiftUI views.
2. **Given** the authentication views, **when** they are displayed, **then** they contain fields for email/password and buttons for "Sign in with Apple" and "Sign in with Google".
3. **Given** the authentication logic, **when** these views are created, **then** a `LoginViewModel` and `RegisterViewModel` are created to handle the logic for these views following MVVM pattern.
4. **Given** the authentication flow, **when** implemented, **then** the views follow the design patterns and styling defined in the architecture document.

## Tasks / Subtasks

- [ ] **Task 1: Create LoginView.swift** (AC: #1, #2, #4)
    - [ ] Create `LoginView.swift` file in `Views/Auth/` directory
    - [ ] Implement SwiftUI view with the following components:
        - App logo/branding at top
        - Email text field with keyboard type `.emailAddress`
        - Password secure field
        - "Forgot Password?" text button
        - "Log In" primary button
        - Divider with "OR" text
        - "Sign in with Apple" button with Apple design guidelines
        - "Sign in with Google" button with Google design guidelines
        - "Don't have an account? Sign Up" navigation link
    - [ ] Use `@StateObject` to inject `LoginViewModel`
    - [ ] Bind text fields to ViewModel properties using `@Published`
    - [ ] Trigger ViewModel methods on button taps
    - [ ] Apply consistent styling with SwiftUI modifiers

- [ ] **Task 2: Create RegisterView.swift** (AC: #1, #2, #4)
    - [ ] Create `RegisterView.swift` file in `Views/Auth/` directory
    - [ ] Implement SwiftUI view with the following components:
        - App logo/branding at top
        - Email text field with keyboard type `.emailAddress`
        - Password secure field with strength indicator
        - Confirm password secure field
        - Terms & Privacy checkbox/toggle
        - "Create Account" primary button
        - Divider with "OR" text
        - "Sign in with Apple" button
        - "Sign in with Google" button
        - "Already have an account? Log In" navigation link
    - [ ] Use `@StateObject` to inject `RegisterViewModel`
    - [ ] Bind form fields to ViewModel properties
    - [ ] Validate that passwords match before enabling submit
    - [ ] Require terms acceptance before allowing registration

- [ ] **Task 3: Create LoginViewModel.swift** (AC: #3)
    - [ ] Create `LoginViewModel.swift` file in `ViewModels/Auth/` directory
    - [ ] Implement as `ObservableObject` class
    - [ ] Add `@Published` properties:
        - `email: String`
        - `password: String`
        - `isLoading: Bool`
        - `errorMessage: String?`
        - `isAuthenticated: Bool`
    - [ ] Define methods (stubs for now, implementation in Story 2.2):
        - `func loginWithEmail() async`
        - `func loginWithApple() async`
        - `func loginWithGoogle() async`
        - `func forgotPassword() async`
    - [ ] Add input validation:
        - Email format validation
        - Password minimum length (8 characters)
    - [ ] Add computed property `canSubmit: Bool` based on validation
    - [ ] Add dependency injection for `AuthService` (protocol, to be created in Story 2.2)

- [ ] **Task 4: Create RegisterViewModel.swift** (AC: #3)
    - [ ] Create `RegisterViewModel.swift` file in `ViewModels/Auth/` directory
    - [ ] Implement as `ObservableObject` class
    - [ ] Add `@Published` properties:
        - `email: String`
        - `password: String`
        - `confirmPassword: String`
        - `acceptedTerms: Bool`
        - `isLoading: Bool`
        - `errorMessage: String?`
        - `registrationComplete: Bool`
    - [ ] Define methods (stubs for now, implementation in Story 2.2):
        - `func registerWithEmail() async`
        - `func registerWithApple() async`
        - `func registerWithGoogle() async`
    - [ ] Add validation:
        - Email format validation
        - Password strength check (min 8 chars, 1 uppercase, 1 number)
        - Passwords match validation
        - Terms acceptance required
    - [ ] Add computed property `canSubmit: Bool` based on all validations
    - [ ] Add dependency injection for `AuthService` protocol

- [ ] **Task 5: Create AuthServiceProtocol.swift** (AC: #3)
    - [ ] Create `AuthServiceProtocol.swift` file in `Services/` directory
    - [ ] Define protocol with placeholder methods:
        - `func signIn(email: String, password: String) async throws -> User`
        - `func signUp(email: String, password: String) async throws -> User`
        - `func signInWithApple() async throws -> User`
        - `func signInWithGoogle() async throws -> User`
        - `func signOut() async throws`
        - `func resetPassword(email: String) async throws`
        - `func getCurrentUser() async -> User?`
    - [ ] Define `User` model struct (placeholder for now):
        - `id: String`
        - `email: String`
        - `createdAt: Date`
    - [ ] Note: Concrete implementation will be in Story 2.2

- [ ] **Task 6: Create Navigation Flow** (AC: #1)
    - [ ] Create `AuthenticationCoordinator.swift` or modify main app entry point
    - [ ] Implement navigation between LoginView and RegisterView
    - [ ] Add conditional rendering: show auth views if not authenticated
    - [ ] On successful authentication, navigate to main app (placeholder destination for now)
    - [ ] Use SwiftUI `NavigationStack` for iOS 16+ navigation

- [ ] **Task 7: Add Form Validation & Error Display** (AC: #2, #3)
    - [ ] Create reusable `ErrorMessageView.swift` component for displaying errors
    - [ ] Add real-time email validation with visual feedback
    - [ ] Add password strength indicator for RegisterView
    - [ ] Show validation errors inline below form fields
    - [ ] Disable submit buttons when validation fails
    - [ ] Add loading spinner on buttons during async operations

- [ ] **Task 8: Write Unit Tests for ViewModels** (AC: #3)
    - [ ] Create `LoginViewModelTests.swift` in `2squareTests/Auth/` directory
    - [ ] Test email validation logic
    - [ ] Test password validation logic
    - [ ] Test `canSubmit` computed property with various input states
    - [ ] Test error message handling
    - [ ] Create `RegisterViewModelTests.swift`
    - [ ] Test all validation rules (email, password strength, match, terms)
    - [ ] Test `canSubmit` logic with all validation combinations
    - [ ] Mock `AuthService` using protocol for testing

- [ ] **Task 9: UI/UX Testing & Refinement** (AC: #1, #2, #4)
    - [ ] Build and run app on iOS Simulator
    - [ ] Verify LoginView renders correctly with all components
    - [ ] Verify RegisterView renders correctly with all components
    - [ ] Test navigation between Login and Register views
    - [ ] Test form validation provides clear feedback
    - [ ] Verify accessibility (VoiceOver labels, dynamic type support)
    - [ ] Test keyboard handling (dismiss on tap outside, return key navigation)
    - [ ] Verify UI adapts to different screen sizes (iPhone SE, Pro Max)

## Dev Notes

### Architecture Requirements

**From `architecture.md`:**
- **MVVM Pattern:** Views are purely presentational, ViewModels contain all logic
- **SwiftUI State Management:** Use `@Published`, `@StateObject`, `@ObservedObject` as appropriate
- **Dependency Injection:** ViewModels depend on service protocols, not concrete implementations
- **Navigation:** Use SwiftUI NavigationStack for iOS 16+ navigation
- **Styling:** Use native SwiftUI modifiers and Asset Catalogs for colors/fonts

**From `epics.md`:**
- Views must support email/password and social auth (Apple, Google)
- ViewModels created to handle logic separation
- Views placed in `Views/Auth/`, ViewModels in `ViewModels/Auth/`

### Technical Specifications

**SwiftUI View Structure:**
```swift
struct LoginView: View {
    @StateObject private var viewModel: LoginViewModel

    var body: some View {
        NavigationStack {
            VStack {
                // Logo
                // Email field
                // Password field
                // Login button
                // Social auth buttons
            }
        }
    }
}
```

**ViewModel Structure:**
```swift
class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let authService: AuthServiceProtocol

    init(authService: AuthServiceProtocol) {
        self.authService = authService
    }

    var canSubmit: Bool {
        isValidEmail(email) && password.count >= 8
    }
}
```

### File Structure Requirements

**New Files to Create:**
```
Views/
└── Auth/
    ├── LoginView.swift
    ├── RegisterView.swift
    └── Components/
        └── ErrorMessageView.swift

ViewModels/
└── Auth/
    ├── LoginViewModel.swift
    └── RegisterViewModel.swift

Services/
└── AuthServiceProtocol.swift

Models/
└── User.swift

2squareTests/
└── Auth/
    ├── LoginViewModelTests.swift
    └── RegisterViewModelTests.swift
```

### Previous Story Intelligence

**From Story 1.1 (Project Initialization):**
- ✅ Project structure includes `Views/`, `ViewModels/`, `Services/` directories
- ✅ SwiftUI is the UI framework
- ✅ Supabase SDK available for future auth implementation

**From Story 1.2 (Core Data Stack):**
- ✅ Protocol-based service pattern established
- ✅ Dependency injection via initializers works well
- ✅ Error handling pattern: custom error types

**From Story 1.4 (Permissions):**
- ✅ Service protocol pattern: define protocol first, implement later
- ✅ SwiftUI component creation pattern established
- ✅ Testing with protocol mocks is effective

### Design Patterns & Best Practices

**Form Validation:**
- Real-time validation as user types
- Visual feedback for valid/invalid states
- Clear error messages below fields
- Disable submit until all validation passes

**Email Validation:**
```swift
func isValidEmail(_ email: String) -> Bool {
    let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
    let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
    return emailPredicate.evaluate(with: email)
}
```

**Password Strength:**
```swift
func passwordStrength(_ password: String) -> PasswordStrength {
    let hasMinLength = password.count >= 8
    let hasUppercase = password.range(of: "[A-Z]", options: .regularExpression) != nil
    let hasNumber = password.range(of: "[0-9]", options: .regularExpression) != nil

    if hasMinLength && hasUppercase && hasNumber {
        return .strong
    } else if hasMinLength {
        return .medium
    } else {
        return .weak
    }
}
```

### Apple Sign In Guidelines

**Requirements:**
- Must use `AuthenticationServices` framework
- Button must follow Apple's design guidelines (color, size, text)
- Must handle errors gracefully (user cancelled, invalid credentials)
- ASAuthorizationController handles the actual sign-in flow

**Google Sign In Guidelines:**
- Use Google Sign-In SDK for iOS
- Follow Google's branding guidelines
- Button styling must match Google's specifications
- Handle OAuth flow securely

### Security Considerations

**Password Handling:**
- Never store passwords in plain text
- Use secure text fields (password is masked)
- Clear password fields after failed authentication
- Implement rate limiting to prevent brute force (server-side, Story 2.2)

**OAuth Security:**
- Verify OAuth tokens server-side
- Use PKCE for Google OAuth
- Validate Apple ID tokens with Supabase
- Never expose client secrets in client code

### User Experience Considerations

**Loading States:**
- Show loading spinner on buttons during authentication
- Disable all inputs while loading
- Provide clear feedback on success/failure

**Error Handling:**
- Network errors: "Unable to connect. Please check your internet."
- Invalid credentials: "Invalid email or password. Please try again."
- Account exists: "An account with this email already exists."
- Generic error: "Something went wrong. Please try again later."

**Keyboard Management:**
- Email field: keyboard type `.emailAddress`, auto-capitalization off
- Password field: secure entry, keyboard type `.default`
- "Next" return key for email → password navigation
- "Done" return key dismisses keyboard from password field

### Accessibility Requirements

**VoiceOver Labels:**
- Email field: "Email address"
- Password field: "Password"
- Login button: "Log in to your account"
- Register button: "Create new account"
- Social buttons: "Sign in with Apple", "Sign in with Google"

**Dynamic Type Support:**
- All text must scale with user's preferred text size
- Layout must adapt to larger text sizes
- Buttons must remain tappable at all sizes

### Testing Strategy

**Unit Tests (ViewModels):**
- Test validation logic with edge cases
- Test state management (`@Published` properties)
- Test async method signatures (actual calls mocked)
- Test computed properties with various input combinations

**UI Tests (Manual for this story):**
- Visual verification of layout and styling
- Navigation flow testing
- Form interaction testing
- Accessibility audit with VoiceOver

**Test Data:**
- Valid email: "test@example.com"
- Invalid emails: "test", "test@", "@example.com", "test@.com"
- Valid password: "Password123"
- Weak passwords: "pass", "password", "12345678"

### Future Compatibility Notes

- User model will be expanded with Supabase user profile (Story 2.2)
- AuthService implementation connects to Supabase (Story 2.2)
- Onboarding flow triggered after successful registration (Story 2.3)
- Session management and persistence added in Story 2.2
- Social auth requires Supabase configuration (Story 2.2)

### References

- [Epic 2 Requirements](docs/epics.md#epic-2-user-authentication--onboarding)
- [Architecture Decision Document](docs/architecture.md#frontend-architecture)
- [MVVM Pattern in SwiftUI](docs/architecture.md#code-organization)
- [Apple Human Interface Guidelines - Sign in with Apple](https://developer.apple.com/design/human-interface-guidelines/sign-in-with-apple)
- [Apple AuthenticationServices Framework](https://developer.apple.com/documentation/authenticationservices)

## Dev Agent Record

### Context Reference

- `docs/epics.md` - Story 2.1 acceptance criteria and technical notes
- `docs/architecture.md` - MVVM pattern, SwiftUI state management, navigation
- `docs/sprint-artifacts/1-2-core-data-stack-implementation.md` - Service protocol pattern
- `docs/sprint-artifacts/1-4-basic-app-permissions.md` - SwiftUI component patterns

### Agent Model Used

Claude Sonnet 4.5 (claude-sonnet-4-5-20250929)

### Debug Log References

(To be filled by Dev Agent during implementation)

### Completion Notes List

(To be filled by Dev Agent during implementation)

### File List

(To be filled by Dev Agent during implementation)
