//
//  PrioritizationView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct PrioritizationView: View {
    @StateObject private var viewModel: PrioritizationViewModel
    @StateObject private var monetizationService: MonetizationService
    @Environment(\.dismiss) private var dismiss

    init(taskService: TaskServiceProtocol, monetizationService: MonetizationService? = nil) {
        let authService = AuthService(supabase: SupabaseClientProvider.shared.client)
        let monetization = monetizationService ?? MonetizationService(authService: authService)
        _monetizationService = StateObject(wrappedValue: monetization)
        _viewModel = StateObject(wrappedValue: PrioritizationViewModel(taskService: taskService, monetizationService: monetization))
    }

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: 12) {
                Text("Select Focus Tasks")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Choose 1-5 most important tasks for today")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)

                // Selection counter
                HStack {
                    Image(systemName: viewModel.canProceed ? "checkmark.circle.fill" : "exclamationmark.circle.fill")
                        .foregroundColor(viewModel.canProceed ? .green : .orange)

                    Text(viewModel.selectionCountText)
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
                .padding(.vertical, 8)
                .padding(.horizontal, 16)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(viewModel.canProceed ? Color.green.opacity(0.1) : Color.orange.opacity(0.1))
                )
            }
            .padding()
            .background(Color(.systemGroupedBackground))

            // Main content
            if viewModel.selectedTasks.isEmpty {
                availableTasksList
            } else {
                TabView {
                    availableTasksList
                        .tabItem {
                            Label("Available", systemImage: "list.bullet")
                        }

                    selectedTasksList
                        .tabItem {
                            Label("Selected", systemImage: "star.fill")
                        }
                }
            }

            // Bottom action button
            Button(action: {
                Task {
                    if await viewModel.savePrioritization() {
                        dismiss()
                    }
                }
            }) {
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                    Text("Confirm Selection")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(viewModel.canProceed ? Color.blue : Color.gray)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .disabled(!viewModel.canProceed)
            .padding()
        }
        .navigationTitle("Prioritize")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await monetizationService.loadUserSubscription()
            await viewModel.loadTasks()
        }
        .alert("Error", isPresented: $viewModel.showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
            }
        }
        .sheet(isPresented: $viewModel.showUpgradePrompt) {
            UpgradePromptView(
                message: viewModel.upgradePromptMessage,
                currentTier: monetizationService.currentTier,
                onDismiss: {
                    viewModel.showUpgradePrompt = false
                },
                onUpgrade: {
                    // TODO: Navigate to subscription management (Story 7.2)
                    viewModel.showUpgradePrompt = false
                }
            )
            .presentationDetents([.large])
        }
    }

    // MARK: - Available Tasks List

    private var availableTasksList: some View {
        List {
            ForEach(viewModel.availableTasks) { task in
                Button(action: {
                    viewModel.toggleTaskSelection(task)
                }) {
                    HStack {
                        // Selection indicator
                        Image(systemName: viewModel.isTaskSelected(task) ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(viewModel.isTaskSelected(task) ? .blue : .gray)
                            .font(.title3)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(task.title)
                                .font(.body)
                                .fontWeight(.medium)
                                .foregroundColor(.primary)

                            HStack {
                                Text(task.category.icon)
                                Text(task.category.rawValue)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }

                        Spacer()
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .listStyle(.plain)
    }

    // MARK: - Selected Tasks List (with reordering)

    private var selectedTasksList: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Drag to reorder by priority")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            List {
                ForEach(Array(viewModel.selectedTasks.enumerated()), id: \.element.id) { index, task in
                    HStack {
                        // Priority number
                        ZStack {
                            Circle()
                                .fill(Color.blue)
                                .frame(width: 32, height: 32)

                            Text("\(index + 1)")
                                .font(.headline)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            Text(task.title)
                                .font(.body)
                                .fontWeight(.medium)

                            HStack {
                                Text(task.category.icon)
                                Text(task.category.rawValue)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }

                        Spacer()

                        Button(action: {
                            viewModel.toggleTaskSelection(task)
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.red)
                                .font(.title3)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .onMove(perform: viewModel.moveTask)
            }
            .listStyle(.plain)
            .environment(\.editMode, .constant(.active))
        }
    }
}

#Preview {
    NavigationView {
        PrioritizationView(taskService: MockTaskService())
    }
}
