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
}
