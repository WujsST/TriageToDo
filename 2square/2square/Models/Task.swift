//
//  Task.swift
//  2square
//
//  Created by AI Dev Agent on 27/12/2025.
//

import Foundation

/// Todo task state enum representing triage workflow states
enum TodoTaskState: String, Codable, CaseIterable {
    case notStarted = "not_started"  // ⬜ Not triaged
    case inProgress = "in_progress"  // ◧ Currently being worked on
    case completed = "completed"      // ◼ Done

    var displayName: String {
        switch self {
        case .notStarted: return "Not Started"
        case .inProgress: return "In Progress"
        case .completed: return "Completed"
        }
    }

    var icon: String {
        switch self {
        case .notStarted: return "⬜"
        case .inProgress: return "◧"
        case .completed: return "◼"
        }
    }

    /// Returns the next state in the triage workflow
    func next() -> TodoTaskState {
        switch self {
        case .notStarted: return .inProgress
        case .inProgress: return .completed
        case .completed: return .completed  // Stay completed (no backward transition)
        }
    }
}

/// Todo task model matching TaskEntity from Core Data
struct TodoTask: Identifiable, Equatable, Codable {
    let id: UUID
    var title: String
    var taskDescription: String?
    var category: TaskCategory
    var state: TodoTaskState
    var isFocus: Bool
    var priorityOrder: Int
    var isQueued: Bool
    var createdAt: Date
    var updatedAt: Date?
    var completedAt: Date?
    let userId: String

    // MARK: - Computed Properties

    /// Formatted creation date
    var formattedCreatedDate: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: createdAt, relativeTo: Date())
    }

    /// Short date format
    var shortDateString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .none
        return formatter.string(from: createdAt)
    }

    /// Whether task is active (not completed)
    var isActive: Bool {
        state != .completed
    }

    /// Whether task can be started (not in progress, not completed)
    var canStart: Bool {
        state == .notStarted
    }

    // MARK: - Initializer

    init(
        id: UUID = UUID(),
        title: String,
        taskDescription: String? = nil,
        category: TaskCategory,
        state: TodoTaskState = .notStarted,
        isFocus: Bool = false,
        priorityOrder: Int = 0,
        isQueued: Bool = false,
        createdAt: Date = Date(),
        updatedAt: Date? = nil,
        completedAt: Date? = nil,
        userId: String
    ) {
        self.id = id
        self.title = title
        self.taskDescription = taskDescription
        self.category = category
        self.state = state
        self.isFocus = isFocus
        self.priorityOrder = priorityOrder
        self.isQueued = isQueued
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.completedAt = completedAt
        self.userId = userId
    }

    // MARK: - Equatable

    static func == (lhs: TodoTask, rhs: TodoTask) -> Bool {
        lhs.id == rhs.id
    }
}

// MARK: - Sample Data (for previews)

extension TodoTask {
    static let sampleWork = TodoTask(
        title: "Review quarterly reports",
        taskDescription: "Go through Q4 performance metrics",
        category: .work,
        userId: "sample-user"
    )

    static let samplePersonal = TodoTask(
        title: "Buy groceries",
        category: .personal,
        state: .inProgress,
        userId: "sample-user"
    )

    static let sampleHealth = TodoTask(
        title: "Morning workout",
        category: .health,
        state: .completed,
        completedAt: Date(),
        userId: "sample-user"
    )

    static let samples: [TodoTask] = [sampleWork, samplePersonal, sampleHealth]
}
