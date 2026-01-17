//
//  BrainDumpNoteViewModel.swift
//  2square
//
//  Created by AI Dev Agent on 08/01/2026.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class BrainDumpNoteViewModel: ObservableObject {
    // MARK: - Published Properties

    @Published var brainDump: BrainDump
    @Published var selectedTaskIds: Set<UUID> = []
    @Published var isProcessing = false
    @Published var showError = false
    @Published var errorMessage: String?

    // MARK: - Dependencies

    private let taskService: TaskServiceProtocol
    private let onTasksCreated: () -> Void

    // MARK: - Computed Properties

    var hasSelectedTasks: Bool {
        !selectedTaskIds.isEmpty
    }

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        return formatter.string(from: brainDump.createdAt)
    }

    // MARK: - Initialization

    init(brainDump: BrainDump, taskService: TaskServiceProtocol, onTasksCreated: @escaping () -> Void) {
        self.brainDump = brainDump
        self.taskService = taskService
        self.onTasksCreated = onTasksCreated
    }

    // MARK: - Public Methods

    /// Toggle task selection for adding to Prioritize
    func toggleTaskSelection(_ taskId: UUID) {
        if selectedTaskIds.contains(taskId) {
            selectedTaskIds.remove(taskId)
        } else {
            selectedTaskIds.insert(taskId)
        }
    }

    /// Select all tasks
    func selectAllTasks() {
        guard let tasks = brainDump.aiExtractedTasks else { return }
        selectedTaskIds = Set(tasks.map { $0.id })
    }

    /// Deselect all tasks
    func deselectAllTasks() {
        selectedTaskIds.removeAll()
    }

    /// Create TodoTask entities for selected tasks and notify parent
    func sendSelectedTasksToPrioritize() async {
        guard !selectedTaskIds.isEmpty else { return }
        guard let aiTasks = brainDump.aiExtractedTasks else { return }

        isProcessing = true
        defer { isProcessing = false }

        let selectedTasks = aiTasks.filter { selectedTaskIds.contains($0.id) }

        do {
            for aiTask in selectedTasks {
                // Create task in database
                _ = try await taskService.createTask(
                    title: aiTask.title,
                    description: aiTask.rationale,
                    category: .work  // Default category
                )
            }

            // Update brain dump extracted tasks count
            let repository = BrainDumpRepository()
            try await repository.updateExtractedTasksCount(
                id: brainDump.id,
                count: selectedTasks.count
            )

            // Notify parent that tasks were created
            onTasksCreated()

            // Clear selection
            selectedTaskIds.removeAll()

        } catch {
            errorMessage = "Failed to create tasks: \(error.localizedDescription)"
            showError = true
        }
    }
}
