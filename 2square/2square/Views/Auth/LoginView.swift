import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel: LoginViewModel
    @State private var showingError = false
    @State private var showSuccessMessage = false

    init(authService: AuthServiceProtocol) {
        _viewModel = StateObject(wrappedValue: LoginViewModel(authService: authService))
    }

    var body: some View {
        VStack(spacing: 20) {
            // Header
            Text("Welcome Back")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)

            Text("Sign in to continue")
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

            // Login Button
            Button(action: {
                Task {
                    await viewModel.signIn()
                }
            }) {
                if viewModel.isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .frame(maxWidth: .infinity)
                        .padding()
                } else {
                    Text("Log In")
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

            // Forgot Password (placeholder for now)
            Button(action: {
                // TODO: Implement forgot password flow
            }) {
                Text("Forgot Password?")
                    .font(.subheadline)
                    .foregroundColor(.blue)
            }
            .padding(.top, 8)

            Divider()
                .padding(.horizontal)
                .padding(.vertical, 20)

            // Social Logins
            Button(action: {
                Task {
                    await viewModel.signInWithApple()
                }
            }) {
                HStack {
                    Image(systemName: "apple.logo")
                    Text("Sign in with Apple")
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
                    await viewModel.signInWithGoogle()
                }
            }) {
                HStack {
                    // You might need to add a Google logo asset for this
                    Image(systemName: "g.circle.fill")
                    Text("Sign in with Google")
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

            // Sign Up Link
            // Note: Navigation to RegisterView will be handled by parent view
            HStack {
                Text("Don't have an account?")
                    .foregroundColor(.secondary)
                Text("Sign Up")
                    .fontWeight(.semibold)
                    .foregroundColor(.blue)
            }
            .padding(.bottom, 20)
        }
        .navigationTitle("Login")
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

                    Text("Logged in successfully!")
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

