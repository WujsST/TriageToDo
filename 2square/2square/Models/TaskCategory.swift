//
//  TaskCategory.swift
//  2square
//
//  Created by Dawid Stępień on 27/12/2025.
//

import Foundation
import SwiftUI

/// Represents task categories for life area organization
enum TaskCategory: String, CaseIterable, Codable {
    case work = "Work"
    case personal = "Personal"
    case health = "Health"

    /// Emoji icon for visual representation
    var icon: String {
        switch self {
        case .work: return "💼"
        case .personal: return "🏠"
        case .health: return "💪"
        }
    }

    /// Category-specific color for UI elements
    var color: Color {
        switch self {
        case .work: return .blue
        case .personal: return .green
        case .health: return .orange
        }
    }

    // MARK: - Minimalist Pill Tag Properties

    /// Subtle pill background color (10% opacity for minimalist design)
    var pillBackgroundColor: Color {
        switch self {
        case .work: return Theme.Colors.categoryWork.opacity(0.1)
        case .personal: return Theme.Colors.categoryPersonal.opacity(0.1)
        case .health: return Theme.Colors.categoryHealth.opacity(0.1)
        }
    }

    /// Pill text color (solid color for contrast)
    var pillTextColor: Color {
        switch self {
        case .work: return Theme.Colors.categoryWork
        case .personal: return Theme.Colors.categoryPersonal
        case .health: return Theme.Colors.categoryHealth
        }
    }

    /// Short label for pill tags (no emoji, uppercase)
    var pillLabel: String {
        return self.rawValue
    }
}
