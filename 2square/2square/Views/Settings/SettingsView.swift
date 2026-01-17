//
//  SettingsView.swift
//  2square
//
//  Created by UX Designer Agent on 31/12/2024.
//

import SwiftUI
import Combine

@MainActor
class SettingsViewModel: ObservableObject {
    @Published var selectedLanguage: AppLanguage = .english
    @Published var selectedTheme: AppTheme = .system
    @Published var isCalendarConnected = false
    @Published var showingCalendarAlert = false
    @Published var showingAboutSheet = false

    enum AppLanguage: String, CaseIterable {
        case english = "English"
        case polish = "Polski"

        var code: String {
            switch self {
            case .english: return "en"
            case .polish: return "pl"
            }
        }
    }

    enum AppTheme: String, CaseIterable {
        case light = "Light"
        case dark = "Dark"
        case system = "System"

        var icon: String {
            switch self {
            case .light: return "sun.max.fill"
            case .dark: return "moon.fill"
            case .system: return "circle.lefthalf.filled"
            }
        }
    }

    func toggleCalendarConnection() {
        if isCalendarConnected {
            // Disconnect logic
            isCalendarConnected = false
        } else {
            // Show alert to explain the feature
            showingCalendarAlert = true
        }
    }

    func connectCalendar() {
        // TODO: Implement Google Calendar OAuth flow
        isCalendarConnected = true
        showingCalendarAlert = false
    }
}

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            List {
                // MARK: - Language Section
                Section {
                    Picker("Language", selection: $viewModel.selectedLanguage) {
                        ForEach(SettingsViewModel.AppLanguage.allCases, id: \.self) { language in
                            Text(language.rawValue).tag(language)
                        }
                    }
                    .pickerStyle(.segmented)
                } header: {
                    Label("Language", systemImage: "globe")
                } footer: {
                    Text("Choose your preferred language for the app interface")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                // MARK: - Theme Section
                Section {
                    ForEach(SettingsViewModel.AppTheme.allCases, id: \.self) { theme in
                        Button(action: {
                            withAnimation {
                                viewModel.selectedTheme = theme
                            }
                            UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        }) {
                            HStack {
                                Image(systemName: theme.icon)
                                    .foregroundColor(viewModel.selectedTheme == theme ? .blue : .gray)
                                    .frame(width: 24)

                                Text(theme.rawValue)
                                    .foregroundColor(.primary)

                                Spacer()

                                if viewModel.selectedTheme == theme {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.blue)
                                        .fontWeight(.semibold)
                                }
                            }
                        }
                    }
                } header: {
                    Label("Theme", systemImage: "paintbrush.fill")
                } footer: {
                    Text("Choose how the app appears. System follows your device settings")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                // MARK: - Google Calendar Section
                Section {
                    Toggle(isOn: $viewModel.isCalendarConnected) {
                        HStack(spacing: 12) {
                            Image(systemName: "calendar.badge.clock")
                                .foregroundColor(.blue)
                                .frame(width: 24)

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Google Calendar")
                                    .font(.body)
                                    .foregroundColor(.primary)

                                if viewModel.isCalendarConnected {
                                    Text("Connected")
                                        .font(.caption)
                                        .foregroundColor(.green)
                                } else {
                                    Text("Not connected")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                    .onChange(of: viewModel.isCalendarConnected) { newValue in
                        if newValue {
                            viewModel.toggleCalendarConnection()
                        }
                    }
                } header: {
                    Label("Integrations", systemImage: "link")
                } footer: {
                    Text("Sync your tasks with Google Calendar for unified scheduling")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                // MARK: - About & Support Section
                Section {
                    // App Version
                    HStack {
                        Image(systemName: "info.circle")
                            .foregroundColor(.blue)
                            .frame(width: 24)
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }

                    // Terms of Service
                    Button(action: {
                        // TODO: Open Terms of Service
                    }) {
                        HStack {
                            Image(systemName: "doc.text")
                                .foregroundColor(.blue)
                                .frame(width: 24)
                            Text("Terms of Service")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }

                    // Privacy Policy
                    Button(action: {
                        // TODO: Open Privacy Policy
                    }) {
                        HStack {
                            Image(systemName: "hand.raised")
                                .foregroundColor(.blue)
                                .frame(width: 24)
                            Text("Privacy Policy")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }

                    // Contact Support
                    Button(action: {
                        // TODO: Open email composer or support URL
                    }) {
                        HStack {
                            Image(systemName: "envelope")
                                .foregroundColor(.blue)
                                .frame(width: 24)
                            Text("Contact Support")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                } header: {
                    Label("About & Support", systemImage: "questionmark.circle")
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
            .alert("Connect Google Calendar", isPresented: $viewModel.showingCalendarAlert) {
                Button("Cancel", role: .cancel) {
                    viewModel.isCalendarConnected = false
                }
                Button("Connect") {
                    viewModel.connectCalendar()
                }
            } message: {
                Text("Connect your Google Calendar to sync tasks as calendar events. This helps you see your task schedule alongside other commitments.")
            }
        }
    }
}

// MARK: - Preview

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
