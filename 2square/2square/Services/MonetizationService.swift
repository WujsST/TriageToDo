//
//  MonetizationService.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation
import Combine

@MainActor
class MonetizationService: ObservableObject {
    // MARK: - Published Properties

    @Published var currentTier: SubscriptionTier = .free
    @Published var voiceDumpsThisMonth: Int = 0
    @Published var voiceMinutesUsedThisMonth: TimeInterval = 0

    // MARK: - Constants

    private let warningThreshold: Double = 0.8 // 80% of time limit triggers warning

    // MARK: - Dependencies

    private let authService: AuthServiceProtocol

    // MARK: - Computed Properties

    var remainingVoiceDumps: Int? {
        guard let limit = currentTier.maxVoiceDumpsPerMonth else {
            return nil // unlimited
        }
        return max(0, limit - voiceDumpsThisMonth)
    }

    var voiceMinutesRemainingInSession: TimeInterval {
        return currentTier.maxVoiceDumpDuration
    }

    var remainingVoiceMinutesThisMonth: TimeInterval? {
        guard let dumpLimit = currentTier.maxVoiceDumpsPerMonth else {
            return nil // unlimited for Pro
        }
        // Calculate max total minutes based on dumps remaining and per-session limit
        let dumpsRemaining = max(0, dumpLimit - voiceDumpsThisMonth)
        let maxMinutesFromDumps = TimeInterval(dumpsRemaining) * currentTier.maxVoiceDumpDuration
        return maxMinutesFromDumps / 60.0 // Convert seconds to minutes
    }

    var usagePercentage: Double {
        guard let limit = currentTier.maxVoiceDumpsPerMonth else {
            return 0.0 // unlimited
        }
        guard limit > 0 else { return 0.0 }
        return Double(voiceDumpsThisMonth) / Double(limit)
    }

    // MARK: - Initialization

    init(authService: AuthServiceProtocol) {
        self.authService = authService
    }

    // MARK: - Public Methods

    func loadUserSubscription() async {
        do {
            guard let user = try await authService.getCurrentUser() else {
                currentTier = .free
                return
            }

            // TODO: Fetch subscription tier from Supabase user metadata
            // For now, default to free tier
            // In production, this would query: user.user_metadata["subscription_tier"]
            currentTier = .free

            // Load voice dump count for current month
            await loadVoiceDumpCount()
        } catch {
            print("Failed to load subscription: \(error)")
            currentTier = .free
        }
    }

    /// Checks if user can select the specified number of focus tasks based on their tier
    /// - Parameter count: Number of focus tasks to select
    /// - Returns: FeatureAccessResult indicating allowed or denied with reason
    func canSelectFocusTasks(count: Int) -> FeatureAccessResult {
        if currentTier.canSelectFocusTasks(count: count) {
            return .allowed
        } else {
            return .denied(reason: "Your \(currentTier.displayName) plan allows up to \(currentTier.maxFocusTasks) focus tasks. Upgrade to select more.")
        }
    }

    /// Checks if user can create a new voice dump based on monthly quota
    /// - Returns: FeatureAccessResult indicating allowed or denied with reason
    func canCreateVoiceDump() -> FeatureAccessResult {
        if currentTier.canCreateVoiceDump(currentMonthCount: voiceDumpsThisMonth) {
            return .allowed
        } else {
            let limit = currentTier.maxVoiceDumpsPerMonth ?? 0
            return .denied(reason: "You've used \(voiceDumpsThisMonth) of \(limit) voice dumps this month. Upgrade for more.")
        }
    }

    /// Checks if a recording duration is within tier limits
    /// - Parameter duration: Recording duration in seconds
    /// - Returns: FeatureAccessResult indicating allowed or denied with reason
    func canRecordVoiceDump(duration: TimeInterval) -> FeatureAccessResult {
        if currentTier.canRecordVoiceDump(duration: duration) {
            return .allowed
        } else {
            let maxMinutes = Int(currentTier.maxVoiceDumpDuration / 60)
            return .denied(reason: "Recording exceeds \(maxMinutes)-minute limit for \(currentTier.displayName) plan. Upgrade for longer recordings.")
        }
    }

    /// Increments the monthly voice dump counter and persists to UserDefaults
    func incrementVoiceDumpCount() {
        voiceDumpsThisMonth += 1
        UserDefaults.standard.set(voiceDumpsThisMonth, forKey: "voiceDumpsThisMonth")
    }

    /// Tracks voice recording duration and persists to UserDefaults
    /// - Parameter duration: Recording duration in seconds
    func trackVoiceMinutes(duration: TimeInterval) {
        voiceMinutesUsedThisMonth += duration
        UserDefaults.standard.set(voiceMinutesUsedThisMonth, forKey: "voiceMinutesUsedThisMonth")
    }

    /// Resets monthly usage counters - called automatically when new month detected
    func resetMonthlyUsage() {
        voiceDumpsThisMonth = 0
        voiceMinutesUsedThisMonth = 0
        UserDefaults.standard.set(0, forKey: "voiceDumpsThisMonth")
        UserDefaults.standard.set(0.0, forKey: "voiceMinutesUsedThisMonth")
    }

    /// Checks if current recording duration has reached 80% of session limit
    /// - Parameter currentDuration: Current recording duration in seconds
    /// - Returns: True if should show warning (at 80%+), false otherwise
    func shouldWarnAboutTimeLimit(currentDuration: TimeInterval) -> Bool {
        let maxDuration = currentTier.maxVoiceDumpDuration
        return currentDuration >= (maxDuration * warningThreshold) && currentDuration < maxDuration
    }

    /// Checks if current recording has exceeded maximum session duration
    /// - Parameter currentDuration: Current recording duration in seconds
    /// - Returns: True if limit exceeded, false otherwise
    func hasExceededTimeLimit(currentDuration: TimeInterval) -> Bool {
        return currentDuration >= currentTier.maxVoiceDumpDuration
    }

    // MARK: - Private Methods

    private func loadVoiceDumpCount() async {
        // Check if we need to reset monthly counter
        let lastResetDate = UserDefaults.standard.object(forKey: "lastMonthlyReset") as? Date ?? Date.distantPast
        let calendar = Calendar.current

        if !calendar.isDate(lastResetDate, equalTo: Date(), toGranularity: .month) {
            resetMonthlyUsage()
            UserDefaults.standard.set(Date(), forKey: "lastMonthlyReset")
        } else {
            // Load stored counts
            voiceDumpsThisMonth = UserDefaults.standard.integer(forKey: "voiceDumpsThisMonth")
            voiceMinutesUsedThisMonth = UserDefaults.standard.double(forKey: "voiceMinutesUsedThisMonth")
        }
    }
}

// MARK: - Feature Access Result

enum FeatureAccessResult {
    case allowed
    case denied(reason: String)

    var isAllowed: Bool {
        if case .allowed = self {
            return true
        }
        return false
    }

    var denialReason: String? {
        if case .denied(let reason) = self {
            return reason
        }
        return nil
    }
}
