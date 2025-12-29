//
//  TimeTrackingService.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation
import Combine
import UIKit

@MainActor
class TimeTrackingService: ObservableObject {
    // MARK: - Published Properties

    @Published var activeTimer: TimeEntry?
    @Published var currentDuration: TimeInterval = 0

    // MARK: - Private Properties

    private var timer: Timer?
    private var persistenceTimer: Timer?
    private let activeTimerKey = "active_time_entry"
    private var lastMilestone: Int = 0 // Track last milestone in seconds

    // Milestones in seconds: 30min, 1h, 2h
    private let milestones: [TimeInterval] = [1800, 3600, 7200]

    // MARK: - Initialization

    init() {
        loadActiveTimer()
        if activeTimer != nil {
            startTimer()
        }
    }

    // MARK: - Public Methods

    func startTimer(for taskId: UUID) {
        // Stop any existing timer
        stopTimer()

        // Create new time entry
        let entry = TimeEntry(taskId: taskId, startTime: Date())
        activeTimer = entry

        // Save to UserDefaults for crash recovery
        saveActiveTimer()

        // Start updating duration
        startTimer()
    }

    func stopTimer() -> TimeEntry? {
        guard var entry = activeTimer else { return nil }

        // Set end time
        entry.endTime = Date()

        // Stop timer updates
        timer?.invalidate()
        timer = nil
        persistenceTimer?.invalidate()
        persistenceTimer = nil

        // Clear active timer
        activeTimer = nil
        currentDuration = 0
        lastMilestone = 0
        clearActiveTimer()

        return entry
    }

    func pauseTimer() {
        timer?.invalidate()
        timer = nil
    }

    func resumeTimer() {
        guard activeTimer != nil else { return }
        startTimer()
    }

    func getElapsedTime() -> TimeInterval {
        return activeTimer?.duration ?? 0
    }

    // MARK: - Private Methods

    private func startTimer() {
        // Update duration every 1 second
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            Task { @MainActor in
                self.currentDuration = self.activeTimer?.duration ?? 0
                self.checkMilestones()
            }
        }

        // Persist state every 60 seconds
        persistenceTimer = Timer.scheduledTimer(withTimeInterval: 60.0, repeats: true) { [weak self] _ in
            Task { @MainActor in
                self?.saveActiveTimer()
            }
        }
    }

    private func checkMilestones() {
        let duration = currentDuration

        for milestone in milestones {
            if duration >= milestone && lastMilestone < Int(milestone) {
                triggerHapticFeedback()
                lastMilestone = Int(milestone)
            }
        }
    }

    private func triggerHapticFeedback() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
    }

    private func saveActiveTimer() {
        guard let entry = activeTimer else { return }

        do {
            let data = try JSONEncoder().encode(entry)
            UserDefaults.standard.set(data, forKey: activeTimerKey)
        } catch {
            print("Failed to save active timer: \(error)")
        }
    }

    private func loadActiveTimer() {
        guard let data = UserDefaults.standard.data(forKey: activeTimerKey) else { return }

        do {
            let entry = try JSONDecoder().decode(TimeEntry.self, from: data)
            // Only restore if the timer started today (prevent stale timers)
            if Calendar.current.isDateInToday(entry.startTime) {
                activeTimer = entry
                currentDuration = entry.duration
            } else {
                clearActiveTimer()
            }
        } catch {
            print("Failed to load active timer: \(error)")
            clearActiveTimer()
        }
    }

    private func clearActiveTimer() {
        UserDefaults.standard.removeObject(forKey: activeTimerKey)
    }

    deinit {
        timer?.invalidate()
        persistenceTimer?.invalidate()
    }
}

// MARK: - Time Entry Storage

extension TimeTrackingService {
    // In a full implementation, these would save to Core Data TimeEntry entity
    // For MVP, we'll store completed entries in UserDefaults

    private var completedEntriesKey: String {
        "completed_time_entries"
    }

    func saveCompletedEntry(_ entry: TimeEntry) {
        var entries = getCompletedEntries()
        entries.append(entry)

        do {
            let data = try JSONEncoder().encode(entries)
            UserDefaults.standard.set(data, forKey: completedEntriesKey)
        } catch {
            print("Failed to save completed entry: \(error)")
        }
    }

    func getCompletedEntries(for taskId: UUID? = nil) -> [TimeEntry] {
        guard let data = UserDefaults.standard.data(forKey: completedEntriesKey) else {
            return []
        }

        do {
            var entries = try JSONDecoder().decode([TimeEntry].self, from: data)

            if let taskId = taskId {
                entries = entries.filter { $0.taskId == taskId }
            }

            return entries
        } catch {
            print("Failed to load completed entries: \(error)")
            return []
        }
    }

    func getTotalTime(for taskId: UUID) -> TimeInterval {
        let entries = getCompletedEntries(for: taskId)
        return entries.reduce(0) { $0 + $1.duration }
    }
}
