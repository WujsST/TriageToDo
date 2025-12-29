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

    // MARK: - Dependencies

    private let authService: AuthServiceProtocol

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
        // TODO: Persist to UserDefaults or Supabase
    }

    func resetMonthlyUsage() {
        voiceDumpsThisMonth = 0
        // TODO: Persist to UserDefaults or Supabase
    }

    // MARK: - Private Methods

    private func loadVoiceDumpCount() async {
        // TODO: Load from UserDefaults or Supabase
        // For now, start at 0
        voiceDumpsThisMonth = 0

        // Check if we need to reset monthly counter
        let lastResetDate = UserDefaults.standard.object(forKey: "lastMonthlyReset") as? Date ?? Date.distantPast
        let calendar = Calendar.current

        if !calendar.isDate(lastResetDate, equalTo: Date(), toGranularity: .month) {
            resetMonthlyUsage()
            UserDefaults.standard.set(Date(), forKey: "lastMonthlyReset")
        } else {
            // Load stored count
            voiceDumpsThisMonth = UserDefaults.standard.integer(forKey: "voiceDumpsThisMonth")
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
