//
//  SecretsDecoder.swift
//  2square
//
//  Created by Dawid Stępień on 18/01/2026.
//

import Foundation

enum Secrets {
    /// Reads OPENAI_API_KEY from Info.plist (injected from Secrets.xcconfig)
    static var openAIAPIKey: String? {
        guard let key = Bundle.main.infoDictionary?["OPENAI_API_KEY"] as? String else {
            return nil
        }
        let trimmed = key.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty,
              !trimmed.contains("$("),
              trimmed.hasPrefix("sk-") else {
            return nil
        }
        return trimmed
    }

    /// Reads CLERK_PUBLISHABLE_KEY from Info.plist (injected from Secrets.xcconfig)
    static var clerkPublishableKey: String? {
        guard let key = Bundle.main.infoDictionary?["CLERK_PUBLISHABLE_KEY"] as? String else {
            return nil
        }
        let trimmed = key.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty,
              !trimmed.contains("$("),
              !trimmed.contains("YOUR_") else {
            return nil
        }
        return trimmed
    }
}
