//
//  InputMode.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation

enum InputMode: String, CaseIterable {
    case text = "Text"
    case voice = "Voice"

    var icon: String {
        switch self {
        case .text:
            return "text.alignleft"
        case .voice:
            return "mic.fill"
        }
    }
}
