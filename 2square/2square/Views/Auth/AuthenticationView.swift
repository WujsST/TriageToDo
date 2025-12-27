import SwiftUI
import Supabase

/// Container view for authentication screens (Login and Register)
/// Provides tab-based navigation between the two flows
struct AuthenticationView: View {
    @State private var selectedTab = 0
    let authService: AuthServiceProtocol

    var body: some View {
        TabView(selection: $selectedTab) {
            LoginView(authService: authService)
                .tabItem {
                    Label("Login", systemImage: "person.fill")
                }
                .tag(0)

            RegisterView(authService: authService)
                .tabItem {
                    Label("Register", systemImage: "person.crop.circle.fill.badge.plus")
                }
                .tag(1)
        }
    }
}

// MARK: - Preview
struct AuthenticationView_Previews: PreviewProvider {
    static var previews: some View {
        AuthenticationView(
            authService: AuthService(supabase: SupabaseClient(
                supabaseURL: URL(string: Config.supabaseURL)!,
                supabaseKey: Config.supabaseAnonKey
            ))
        )
    }
}
