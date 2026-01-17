//
//  InputMode.swift
//  2square
//
//  Created by AI Dev Agent on 29/12/2025.
//

import Foundation

enum InputMode: String, CaseIterable {
    case voice = "Voice"
    case text = "Text"

    var icon: String {
        switch self {
        case .text:
            return "keyboard"
        case .voice:
            return "waveform"
        }
    }
}
