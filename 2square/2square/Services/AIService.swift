//
//  AIService.swift
//  2square
//
//  AI Service for task extraction and analysis
//

import Foundation

// MARK: - Extracted Task Model
struct ExtractedTask: Identifiable {
    let id = UUID()
    let title: String
    let description: String?
    let suggestedCategory: TaskCategory
}

// MARK: - AI Service Errors
enum AIServiceError: Error, LocalizedError {
    case emptyInput
    case parsingFailed
    case apiError(String)
    
    var errorDescription: String? {
        switch self {
        case .emptyInput:
            return "Input text is empty"
        case .parsingFailed:
            return "Failed to parse tasks from input"
        case .apiError(let message):
            return "API Error: \(message)"
        }
    }
}

// MARK: - AI Service Implementation (Offline/Mock for now)
class AIService: AIServiceProtocol {
    
    // Keywords for category detection
    private let workKeywords = ["work", "meeting", "email", "project", "deadline", "client", "presentation", "report", "office", "call", "praca", "spotkanie", "mail", "projekt", "termin", "klient", "prezentacja", "raport", "biuro", "telefon"]
    private let healthKeywords = ["gym", "exercise", "doctor", "health", "workout", "run", "yoga", "medicine", "sleep", "diet", "siłownia", "ćwiczenia", "lekarz", "zdrowie", "trening", "bieg", "joga", "lekarstwo", "sen", "dieta"]
    private let personalKeywords = ["home", "family", "shopping", "clean", "cook", "friends", "hobby", "relax", "garden", "pet", "dom", "rodzina", "zakupy", "sprzątanie", "gotowanie", "przyjaciele", "hobby", "odpoczynek", "ogród", "zwierzę"]
    
    func extractTasks(from text: String) async throws -> [ExtractedTask] {
        let trimmedText = text.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedText.isEmpty else {
            throw AIServiceError.emptyInput
        }
        
        // Split by newlines, bullets, numbers, or semicolons
        let lines = splitIntoLines(trimmedText)
        
        var tasks: [ExtractedTask] = []
        
        for line in lines {
            let cleanedLine = cleanLine(line)
            if cleanedLine.count >= 3 {
                let category = detectCategory(for: cleanedLine)
                let task = ExtractedTask(
                    title: cleanedLine,
                    description: nil,
                    suggestedCategory: category
                )
                tasks.append(task)
            }
        }
        
        // If no tasks extracted but we have text, treat whole text as one task
        if tasks.isEmpty && trimmedText.count >= 3 {
            let category = detectCategory(for: trimmedText)
            tasks.append(ExtractedTask(
                title: String(trimmedText.prefix(100)),
                description: trimmedText.count > 100 ? trimmedText : nil,
                suggestedCategory: category
            ))
        }
        
        return tasks
    }
    
    // MARK: - Private Helpers
    
    private func splitIntoLines(_ text: String) -> [String] {
        // Split by common delimiters
        let separators = CharacterSet.newlines.union(CharacterSet(charactersIn: ";"))
        var lines = text.components(separatedBy: separators)
        
        // Also handle bullet points and numbers
        var result: [String] = []
        for line in lines {
            // Check for bullet patterns like "- ", "• ", "* "
            let bulletPatterns = ["- ", "• ", "* ", "→ ", ">> "]
            var subLines = [line]
            
            for pattern in bulletPatterns {
                var newSubLines: [String] = []
                for subLine in subLines {
                    let parts = subLine.components(separatedBy: pattern)
                    newSubLines.append(contentsOf: parts)
                }
                subLines = newSubLines
            }
            
            // Check for numbered lists like "1. ", "2) "
            for subLine in subLines {
                let numberedPattern = #"^\d+[\.\)]\s*"#
                if let regex = try? NSRegularExpression(pattern: numberedPattern) {
                    let range = NSRange(subLine.startIndex..., in: subLine)
                    let cleaned = regex.stringByReplacingMatches(in: subLine, range: range, withTemplate: "")
                    result.append(cleaned)
                } else {
                    result.append(subLine)
                }
            }
        }
        
        return result
    }
    
    private func cleanLine(_ line: String) -> String {
        var cleaned = line.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Remove leading bullets and numbers
        let prefixPatterns = ["- ", "• ", "* ", "→ ", ">> "]
        for pattern in prefixPatterns {
            if cleaned.hasPrefix(pattern) {
                cleaned = String(cleaned.dropFirst(pattern.count))
            }
        }
        
        // Capitalize first letter
        if let first = cleaned.first {
            cleaned = first.uppercased() + cleaned.dropFirst()
        }
        
        return cleaned.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    private func detectCategory(for text: String) -> TaskCategory {
        let lowercased = text.lowercased()
        
        // Count keyword matches
        let workScore = workKeywords.filter { lowercased.contains($0) }.count
        let healthScore = healthKeywords.filter { lowercased.contains($0) }.count
        let personalScore = personalKeywords.filter { lowercased.contains($0) }.count
        
        if workScore > healthScore && workScore > personalScore {
            return .work
        } else if healthScore > workScore && healthScore > personalScore {
            return .health
        } else if personalScore > 0 {
            return .personal
        }
        
        // Default to personal if no keywords match
        return .personal
    }
}
