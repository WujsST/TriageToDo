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

    func canSelectFocusTasks(count: Int) -> FeatureAccessResult {
        if currentTier.canSelectFocusTasks(count: count) {
            return .allowed
        } else {
            return .denied(reason: "Your \(currentTier.displayName) plan allows up to \(currentTier.maxFocusTasks) focus tasks. Upgrade to select more.")
        }
    }

    func canCreateVoiceDump() -> FeatureAccessResult {
        if currentTier.canCreateVoiceDump(currentMonthCount: voiceDumpsThisMonth) {
            return .allowed
        } else {
            let limit = currentTier.maxVoiceDumpsPerMonth ?? 0
            return .denied(reason: "You've used \(voiceDumpsThisMonth) of \(limit) voice dumps this month. Upgrade for more.")
        }
    }

    func canRecordVoiceDump(duration: TimeInterval) -> FeatureAccessResult {
        if currentTier.canRecordVoiceDump(duration: duration) {
            return .allowed
        } else {
            let maxMinutes = Int(currentTier.maxVoiceDumpDuration / 60)
            return .denied(reason: "Recording exceeds \(maxMinutes)-minute limit for \(currentTier.displayName) plan. Upgrade for longer recordings.")
        }
    }

    func incrementVoiceDumpCount() {
        voiceDumpsThisMonth += 1
        UserDefaults.standard.set(voiceDumpsThisMonth, forKey: "voiceDumpsThisMonth")
    }

    func trackVoiceMinutes(duration: TimeInterval) {
        voiceMinutesUsedThisMonth += duration
        UserDefaults.standard.set(voiceMinutesUsedThisMonth, forKey: "voiceMinutesUsedThisMonth")
    }

    func resetMonthlyUsage() {
        voiceDumpsThisMonth = 0
        voiceMinutesUsedThisMonth = 0
        UserDefaults.standard.set(0, forKey: "voiceDumpsThisMonth")
        UserDefaults.standard.set(0.0, forKey: "voiceMinutesUsedThisMonth")
    }

    func shouldWarnAboutTimeLimit(currentDuration: TimeInterval) -> Bool {
        let maxDuration = currentTier.maxVoiceDumpDuration
        return currentDuration >= (maxDuration * 0.8) && currentDuration < maxDuration
    }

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
