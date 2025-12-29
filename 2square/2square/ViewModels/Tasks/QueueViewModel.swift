//
//  QueueViewModel.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class QueueViewModel: ObservableObject {
    @Published var queuedTasks: [TodoTask] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var showAlert: Bool = false
    @Published var alertMessage: String = ""

    private let taskService: TaskServiceProtocol

    init(taskService: TaskServiceProtocol) {
        self.taskService = taskService
    }

    var isEmpty: Bool {
        queuedTasks.isEmpty
    }

    var queueCount: Int {
        queuedTasks.count
    }

    func fetchQueuedTasks() async {
        isLoading = true
        errorMessage = nil

        do {
            queuedTasks = try await taskService.fetchQueuedTasks()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func promoteTask(_ task: TodoTask) async {
        errorMessage = nil

        do {
            _ = try await taskService.promoteTask(task.id)
            // Remove from queue list
            queuedTasks.removeAll { $0.id == task.id }
        } catch let error as TaskServiceError {
            if case .activeTaskLimitReached = error {
                alertMessage = error.errorDescription ?? "Active task limit reached."
                showAlert = true
            } else {
                errorMessage = error.errorDescription
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func deleteTask(_ task: TodoTask) async {
        errorMessage = nil

        do {
            try await taskService.deleteTask(task.id)
            // Remove from queue list
            queuedTasks.removeAll { $0.id == task.id }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func refreshTasks() async {
        await fetchQueuedTasks()
    }
}
