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

    // Navigation state for menu items
    @State private var showSettings = false
    @State private var showNotes = false
    @State private var showStats = false

    private let taskService: TaskServiceProtocol

    init(taskService: TaskServiceProtocol, monetizationService: MonetizationService? = nil) {
        self.taskService = taskService
        let authService = AuthService(supabase: SupabaseClientProvider.shared.client)
        let monetization = monetizationService ?? MonetizationService(authService: authService)
        _monetizationService = StateObject(wrappedValue: monetization)
        _viewModel = StateObject(wrappedValue: PrioritizationViewModel(taskService: taskService, monetizationService: monetization))
    }

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: 12) {
                Text("Order Your Tasks")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Drag to reorder. Top 5 will show on Focus screen.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)

                // Task count
                HStack {
                    Image(systemName: "list.number")
                        .foregroundColor(.blue)

                    Text("\(viewModel.allTasks.count) tasks")
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
                .padding(.vertical, 8)
                .padding(.horizontal, 16)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.blue.opacity(0.1))
                )
            }
            .padding()
            .background(Color.white)

            // Inline task input box
            InlineTaskInput(
                text: $viewModel.newTaskText,
                placeholder: "Add task...",
                onSubmit: {
                    Task {
                        await viewModel.addInlineTask()
                    }
                },
                onVoiceInput: nil
            )
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.bottom, Theme.Spacing.sm)

            // Reorderable task list
            if viewModel.allTasks.isEmpty {
                VStack(spacing: 16) {
                    Spacer()
                    Image(systemName: "tray")
                        .font(.system(size: 48))
                        .foregroundColor(.gray)
                    Text("No tasks yet")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    Text("Type above to add your first task")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Spacer()
                }
            } else {
                List {
                    ForEach(Array(viewModel.allTasks.enumerated()), id: \.element.id) { index, task in
                        VStack(spacing: 0) {
                            HStack {
                                // Priority number (top 5 highlighted)
                                ZStack {
                                    Circle()
                                        .fill(index < 5 ? Color.blue : Color.gray.opacity(0.3))
                                        .frame(width: 32, height: 32)

                                    Text("\(index + 1)")
                                        .font(.headline)
                                        .fontWeight(.bold)
                                        .foregroundColor(index < 5 ? .white : .gray)
                                }

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(task.title)
                                        .font(.body)
                                        .fontWeight(.medium)
                                        .foregroundColor(index < 5 ? .primary : .secondary)

                                    HStack {
                                        Text(task.category.icon)
                                        Text(task.category.rawValue)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                }

                                Spacer()

                                if index < 5 {
                                    Image(systemName: "star.fill")
                                        .foregroundColor(.yellow)
                                        .font(.caption)
                                }
                            }
                        }
                    }
                    .onMove(perform: viewModel.moveTask)
                }
                .listStyle(.plain)
                .environment(\.editMode, .constant(.active))
            }
        }
        .navigationTitle("Prioritize")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Menu {
                    Button {
                        showSettings = true
                    } label: {
                        Label("Settings", systemImage: "gearshape")
                    }

                    Button {
                        showNotes = true
                    } label: {
                        Label("Notes", systemImage: "doc.text")
                    }

                    Button {
                        showStats = true
                    } label: {
                        Label("Statistics", systemImage: "chart.bar")
                    }
                } label: {
                    Image(systemName: "line.3.horizontal")
                        .font(.title2)
                        .foregroundColor(.black)
                }
            }
        }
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
                    viewModel.showUpgradePrompt = false
                }
            )
            .presentationDetents([.large])
        }
        .sheet(isPresented: $showSettings) {
            NavigationView {
                SettingsView()
            }
        }
        .sheet(isPresented: $showNotes) {
            NavigationView {
                BrainDumpHistoryListView()
            }
        }
        .sheet(isPresented: $showStats) {
            NavigationView {
                StatsView(
                    taskService: taskService,
                    timeTrackingService: TimeTrackingService()
                )
            }
        }
    }
}

#Preview {
    NavigationView {
        PrioritizationView(taskService: MockTaskService())
    }
}
