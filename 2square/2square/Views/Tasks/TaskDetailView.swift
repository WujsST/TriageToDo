//
//  TaskDetailView.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import SwiftUI

struct TaskDetailView: View {
    @StateObject private var viewModel: TaskDetailViewModel
    @Environment(\.dismiss) private var dismiss
    @FocusState private var titleFieldFocused: Bool
    @State private var showUnsavedChangesAlert = false
    @State private var showSuccessMessage = false

    init(task: TodoTask, taskService: TaskServiceProtocol) {
        _viewModel = StateObject(wrappedValue: TaskDetailViewModel(task: task, taskService: taskService))
    }

    var body: some View {
        Form {
            Section {
                TextField("Task title", text: $viewModel.title)
                    .focused($titleFieldFocused)
                    .submitLabel(.next)
                    .onChange(of: viewModel.title) { _, _ in
                        viewModel.detectChanges()
                    }

                TextField("Description (optional)", text: $viewModel.taskDescription, axis: .vertical)
                    .lineLimit(3...6)
                    .submitLabel(.done)
                    .onChange(of: viewModel.taskDescription) { _, _ in
                        viewModel.detectChanges()
                    }
            } header: {
                Text("Task Details")
            } footer: {
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }
            }

            Section {
                Picker("Category", selection: $viewModel.selectedCategory) {
                    ForEach(TaskCategory.allCases, id: \.self) { category in
                        HStack {
                            Text(category.icon)
                            Text(category.rawValue)
                        }
                        .tag(category)
                    }
                }
                .pickerStyle(.menu)
                .onChange(of: viewModel.selectedCategory) { _, _ in
                    viewModel.detectChanges()
                }
            } header: {
                Text("Category")
            }

            Section {
                HStack {
                    Text("Created")
                    Spacer()
                    Text(viewModel.formattedCreatedDate)
                        .foregroundColor(.secondary)
                }

                if let updatedDate = viewModel.formattedUpdatedDate {
                    HStack {
                        Text("Last Modified")
                        Spacer()
                        Text(updatedDate)
                            .foregroundColor(.secondary)
                    }
                }
            } header: {
                Text("Metadata")
            }
        }
        .navigationTitle("Edit Task")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    Task {
                        await saveTask()
                    }
                }
                .disabled(!viewModel.canSave || viewModel.isLoading)
            }

            ToolbarItem(placement: .keyboard) {
                Button("Done") {
                    titleFieldFocused = false
                }
            }
        }
        .interactiveDismissDisabled(viewModel.hasUnsavedChanges)
        .onAppear {
            titleFieldFocused = true
        }
        .overlay {
            if showSuccessMessage {
                successOverlay
            }
        }
        .alert("Unsaved Changes", isPresented: $showUnsavedChangesAlert) {
            Button("Discard", role: .destructive) {
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("You have unsaved changes. Are you sure you want to discard them?")
        }
    }

    private var successOverlay: some View {
        VStack {
            Spacer()
            HStack(spacing: 12) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                    .font(.title2)

                Text("Task updated!")
                    .font(.headline)
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
            .padding(.bottom, 50)
        }
        .transition(.move(edge: .bottom).combined(with: .opacity))
    }

    private func saveTask() async {
        guard viewModel.validateInput() else {
            return
        }

        do {
            _ = try await viewModel.saveChanges()

            withAnimation(.spring()) {
                showSuccessMessage = true
            }

            try? await Task.sleep(nanoseconds: 800_000_000)
            dismiss()
        } catch {
            // Error is already set in viewModel.errorMessage
        }
    }
}

// MARK: - Preview

struct TaskDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            TaskDetailView(
                task: TodoTask(
                    id: UUID(),
                    title: "Sample Task",
                    taskDescription: "Sample description",
                    category: .work,
                    state: .notStarted,
                    isFocus: false,
                    priorityOrder: 0,
                    isQueued: false,
                    createdAt: Date(),
                    updatedAt: nil,
                    completedAt: nil,
                    userId: "test-user"
                ),
                taskService: MockTaskService()
            )
        }
    }
}
