import SwiftUI

struct RegisterView: View {
    @StateObject private var viewModel: RegisterViewModel
    @State private var showingError = false
    @State private var showSuccessMessage = false

    init(authService: AuthServiceProtocol) {
        _viewModel = StateObject(wrappedValue: RegisterViewModel(authService: authService))
    }

    var body: some View {
        VStack(spacing: 20) {
            // Header
            Text("Create Account")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)

            Text("Sign up to get started")
                .font(.subheadline)
                .foregroundColor(.secondary)

            Spacer()

            // Email Input
            TextField("Email", text: $viewModel.email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)
                .disabled(viewModel.isLoading)
                .padding(.horizontal)

            // Password Input
            SecureField("Password", text: $viewModel.password)
                .textFieldStyle(.roundedBorder)
                .disabled(viewModel.isLoading)
                .padding(.horizontal)

            // Confirm Password Input
            SecureField("Confirm Password", text: $viewModel.confirmPassword)
                .textFieldStyle(.roundedBorder)
                .disabled(viewModel.isLoading)
                .padding(.horizontal)

            // Password Requirements Hint
            Text("Password must be at least 6 characters")
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

            // Sign Up Button
            Button(action: {
                Task {
                    await viewModel.signUp()
                }
            }) {
                if viewModel.isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .frame(maxWidth: .infinity)
                        .padding()
                } else {
                    Text("Sign Up")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
            }
            .background(viewModel.isLoading ? Color.gray : Color.blue)
            .cornerRadius(10)
            .disabled(viewModel.isLoading)
            .padding(.horizontal)

            Divider()
                .padding(.horizontal)
                .padding(.vertical, 20)

            // Social Logins
            Button(action: {
                Task {
                    await viewModel.signUpWithApple()
                }
            }) {
                HStack {
                    Image(systemName: "apple.logo")
                    Text("Sign up with Apple")
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
            }
            .background(Color.black)
            .cornerRadius(10)
            .padding(.horizontal)

            Button(action: {
                Task {
                    await viewModel.signUpWithGoogle()
                }
            }) {
                HStack {
                    Image(systemName: "g.circle.fill")
                    Text("Sign up with Google")
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
            }
            .background(Color.red)
            .cornerRadius(10)
            .padding(.horizontal)

            Spacer()

            // Login Link
            // Note: Navigation to LoginView will be handled by parent view
            HStack {
                Text("Already have an account?")
                    .foregroundColor(.secondary)
                Text("Log In")
                    .fontWeight(.semibold)
                    .foregroundColor(.blue)
            }
            .padding(.bottom, 20)
        }
        .navigationTitle("Register")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Error", isPresented: $showingError) {
            Button("OK") {
                viewModel.errorMessage = nil
            }
        } message: {
            Text(viewModel.errorMessage ?? "An error occurred")
        }
        .onChange(of: viewModel.errorMessage) { _, newValue in
            showingError = (newValue != nil)
        }
        .overlay(alignment: .top) {
            if showSuccessMessage {
                HStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                        .font(.title2)

                    Text("Account created!")
                        .font(.headline)
                        .foregroundColor(.primary)
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(12)
                .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
                .transition(.move(edge: .top).combined(with: .opacity))
                .padding(.top, 50)
            }
        }
        .onChange(of: viewModel.isLoading) { oldValue, newValue in
            // When loading stops and there's no error, show success
            if oldValue && !newValue && viewModel.errorMessage == nil {
                withAnimation(.spring()) {
                    showSuccessMessage = true
                }

                // Hide after 1 second
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    withAnimation {
                        showSuccessMessage = false
                    }
                }
            }
        }
    }
}

