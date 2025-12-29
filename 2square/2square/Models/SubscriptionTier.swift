//
//  SubscriptionTier.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation

enum SubscriptionTier: String, Codable {
    case free = "free"
    case basic = "basic"
    case pro = "pro"

    // MARK: - Focus Task Limits

    var maxFocusTasks: Int {
        switch self {
        case .free:
            return 3
        case .basic, .pro:
            return 5
        }
    }

    // MARK: - Voice Dump Limits

    var maxVoiceDumpsPerMonth: Int? {
        switch self {
        case .free:
            return 5
        case .basic:
            return 20
        case .pro:
            return nil // unlimited
        }
    }

    var maxVoiceDumpDuration: TimeInterval {
        switch self {
        case .free:
            return 300 // 5 minutes
        case .basic:
            return 600 // 10 minutes
        case .pro:
            return 900 // 15 minutes
        }
    }

    // MARK: - Display Information

    var displayName: String {
        switch self {
        case .free:
            return "Free"
        case .basic:
            return "Basic"
        case .pro:
            return "Pro"
        }
    }

    var description: String {
        switch self {
        case .free:
            return "3 focus tasks, 5 voice dumps/month"
        case .basic:
            return "5 focus tasks, 20 voice dumps/month"
        case .pro:
            return "5 focus tasks, unlimited voice dumps"
        }
    }

    // MARK: - Feature Access

    func canSelectFocusTasks(count: Int) -> Bool {
        return count <= maxFocusTasks
    }

    func canCreateVoiceDump(currentMonthCount: Int) -> Bool {
        guard let limit = maxVoiceDumpsPerMonth else {
            return true // unlimited for Pro
        }
        return currentMonthCount < limit
    }

    func canRecordVoiceDump(duration: TimeInterval) -> Bool {
        return duration <= maxVoiceDumpDuration
    }
}
