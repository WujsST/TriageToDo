//
//  TimeEntry.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation

struct TimeEntry: Identifiable, Codable {
    let id: UUID
    let taskId: UUID
    let startTime: Date
    var endTime: Date?
    var duration: TimeInterval {
        if let end = endTime {
            return end.timeIntervalSince(startTime)
        }
        return Date().timeIntervalSince(startTime)
    }

    init(id: UUID = UUID(), taskId: UUID, startTime: Date = Date(), endTime: Date? = nil) {
        self.id = id
        self.taskId = taskId
        self.startTime = startTime
        self.endTime = endTime
    }

    var formattedDuration: String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60
        let seconds = Int(duration) % 60

        if hours > 0 {
            return String(format: "%dh %02dm", hours, minutes)
        } else if minutes > 0 {
            return String(format: "%dm %02ds", minutes, seconds)
        } else {
            return String(format: "%ds", seconds)
        }
    }
}

// NOTE: TimeEntry should also be added as a Core Data entity with the following attributes:
// - id: UUID
// - task_id: UUID (relationship to TaskEntity)
// - start_time: Date
// - end_time: Date (optional)
// - created_at: Date
//
// For MVP, we're using UserDefaults for active timer persistence.
// Full Core Data integration to be completed in future iteration.
