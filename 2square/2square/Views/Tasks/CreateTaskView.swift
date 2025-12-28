//
//  CreateTaskView.swift
//  2square
//
//  Created by AI Dev Agent on 27/12/2025.
//

import SwiftUI

struct CreateTaskView: View {
    @StateObject private var viewModel: CreateTaskViewModel
    @Environment(\.dismiss) private var dismiss
    @FocusState private var titleFieldFocused: Bool
    @State private var showSuccessMessage = false

    init(taskService: TaskServiceProtocol) {
        _viewModel = StateObject(wrappedValue: CreateTaskViewModel(taskService: taskService))
    }

    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Task title", text: $viewModel.title)
                        .focused($titleFieldFocused)
                        .submitLabel(.next)

                    TextField("Description (optional)", text: $viewModel.taskDescription, axis: .vertical)
                        .lineLimit(3...6)
                        .submitLabel(.done)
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
                } header: {
                    Text("Category")
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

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
            .onAppear {
                titleFieldFocused = true
            }
            .overlay {
                if showSuccessMessage {
                    successOverlay
                }
            }
        }
    }

    private var successOverlay: some View {
        VStack {
            Spacer()
            HStack(spacing: 12) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                    .font(.title2)

                Text("Task created!")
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
        do {
            _ = try await viewModel.createTask()

            // Show success message
            withAnimation(.spring()) {
                showSuccessMessage = true
            }

            // Dismiss after delay
            try? await Task.sleep(nanoseconds: 800_000_000)
            dismiss()
        } catch {
            // Error is already set in viewModel.errorMessage
            // Silently handle - user sees error in form
        }
    }
}

// MARK: - Preview

struct CreateTaskView_Previews: PreviewProvider {
    static var previews: some View {
        CreateTaskView(taskService: MockTaskService())
    }
}
