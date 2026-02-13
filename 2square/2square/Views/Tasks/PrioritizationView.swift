//
//  PrioritizationView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct PrioritizationView: View {
    @ObservedObject var viewModel: PrioritizationViewModel
    @ObservedObject var monetizationService: MonetizationService
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedTaskForEdit: TodoTask?
    @State private var showCompletedTasks = false
    @Environment(\.colorScheme) private var colorScheme

    private let taskService: TaskServiceProtocol

    init(viewModel: PrioritizationViewModel, monetizationService: MonetizationService, taskService: TaskServiceProtocol) {
        self.viewModel = viewModel
        self.monetizationService = monetizationService
        self.taskService = taskService
    }

    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(spacing: 12) {
                Text("Order Your Tasks")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(Theme.Colors.textPrimary)

                Text("Drag to reorder. Top 5 will show on Focus screen.")
                    .font(.subheadline)
                    .foregroundColor(Theme.Colors.textSecondary)
                    .multilineTextAlignment(.center)

                // Task count
                HStack {
                    Image(systemName: "list.number")
                        .foregroundColor(Theme.Colors.accent)

                    Text("\(viewModel.allTasks.count) tasks")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(Theme.Colors.textPrimary)
                }
                .padding(.vertical, 8)
                .padding(.horizontal, 16)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Theme.Colors.accent.opacity(colorScheme == .dark ? 0.18 : 0.12))
                )
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Theme.Colors.backgroundSecondary)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(Theme.Colors.border, lineWidth: 1)
                    )
            )
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.top, Theme.Spacing.md)
            .background(Theme.Colors.background)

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
            .background(Theme.Colors.background)

            // Reorderable task list
            List {
                if viewModel.allTasks.isEmpty {
                    completedSection
                    emptyStateSection
                } else {
                    ForEach(Array(viewModel.allTasks.enumerated()), id: \.element.id) { index, task in
                        VStack(spacing: 0) {
                            HStack {
                                // Priority number (top 5 highlighted)
                                ZStack {
                                    Circle()
                                        .fill(index < 5 ? Theme.Colors.accent : Theme.Colors.border)
                                        .frame(width: 32, height: 32)

                                    Text("\(index + 1)")
                                        .font(.headline)
                                        .fontWeight(.bold)
                                        .foregroundColor(index < 5 ? .white : Theme.Colors.textSecondary)
                                }

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(task.title)
                                        .font(.body)
                                        .fontWeight(.medium)
                                        .foregroundColor(index < 5 ? Theme.Colors.textPrimary : Theme.Colors.textSecondary)

                                    HStack {
                                        Text(task.category.icon)
                                        Text(task.category.rawValue)
                                            .font(.caption)
                                            .foregroundColor(Theme.Colors.textSecondary)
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
                        .contextMenu {
                            Button {
                                selectedTaskForEdit = task
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            
                            Button(role: .destructive) {
                                Task {
                                    await viewModel.deleteTask(task)
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                        .listRowBackground(Theme.Colors.background)
                    }
                    .onMove(perform: viewModel.moveTask)

                    completedSection
                }
            }
            .listStyle(.plain)
            .scrollIndicators(.visible, axes: .vertical)
            .environment(\.editMode, .constant(.active))
            .frame(maxHeight: .infinity)
            .safeAreaInset(edge: .bottom) {
                Color.clear.frame(height: CarouselToggleBar.overlayHeight)
            }
        }
        .background(Theme.Colors.background)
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
                    viewModel.showUpgradePrompt = false
                }
            )
            .presentationDetents([.large])
        }
        .sheet(item: $selectedTaskForEdit) { task in
            NavigationView {
                TaskDetailView(task: task, taskService: taskService)
            }
            .onDisappear {
                Task {
                    await viewModel.loadTasks()
                }
            }
        }
    }

    private var emptyStateSection: some View {
        Section {
            VStack(spacing: 16) {
                Image(systemName: "tray")
                    .font(.system(size: 48))
                    .foregroundColor(Theme.Colors.textSecondary)
                Text("No tasks yet")
                    .font(.headline)
                    .foregroundColor(Theme.Colors.textSecondary)
                Text("Type above to add your first task")
                    .font(.subheadline)
                    .foregroundColor(Theme.Colors.textSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .listRowSeparator(.hidden)
            .listRowBackground(Theme.Colors.background)
        }
    }

    private var completedSection: some View {
        Section {
            DisclosureGroup("Completed (\(viewModel.completedTasks.count))", isExpanded: $showCompletedTasks) {
                if viewModel.completedTasks.isEmpty {
                    Text("No completed tasks yet")
                        .foregroundColor(Theme.Colors.textSecondary)
                        .font(.subheadline)
                } else {
                    ForEach(viewModel.completedTasks) { task in
                        HStack {
                            Text(task.title)
                                .foregroundColor(Theme.Colors.textSecondary)
                            Spacer()
                            Text(task.category.icon)
                        }
                        .contextMenu {
                            Button {
                                selectedTaskForEdit = task
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            
                            Button(role: .destructive) {
                                Task {
                                    await viewModel.deleteTask(task)
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
            }
        }
        .listRowBackground(Theme.Colors.background)
    }
}

#Preview {
    let authService = AuthService(supabase: SupabaseClientProvider.shared.client)
    let monetizationService = MonetizationService(authService: authService)
    let taskService = MockTaskService()
    let viewModel = PrioritizationViewModel(taskService: taskService, monetizationService: monetizationService)
    
    NavigationView {
        PrioritizationView(viewModel: viewModel, monetizationService: monetizationService, taskService: taskService)
    }
}
