//
//  BrainDumpAIService.swift
//  2square
//
//  AI Agents for BrainDump analysis
//

import Foundation

// MARK: - AI Processing Result
struct AIProcessingResult {
    let summary: String?
    let keyTopics: [String]?
    let extractedTasks: [AIExtractedTask]
}

// MARK: - BrainDump AI Service Protocol
protocol BrainDumpAIServiceProtocol {
    func processNote(content: String) async throws -> AIProcessingResult
}

// MARK: - BrainDump AI Service
class BrainDumpAIService: BrainDumpAIServiceProtocol {
    
    private let minContentForSummary = 200
    private let openAIService = OpenAIService()
    
    func processNote(content: String) async throws -> AIProcessingResult {
        // Try GPT-based processing if API is configured
        if openAIService.isConfigured {
            return try await processWithGPT(content: content)
        }
        
        // Fallback to offline processing
        return processOffline(content: content)
    }
    
    // MARK: - GPT-based Processing
    
    private func processWithGPT(content: String) async throws -> AIProcessingResult {
        async let tasksTask = openAIService.extractTasks(from: content)
        async let summaryTask = openAIService.generateSummary(from: content)
        
        let (tasks, summaryResult) = try await (tasksTask, summaryTask)
        
        return AIProcessingResult(
            summary: summaryResult?.summary,
            keyTopics: summaryResult?.keyTopics,
            extractedTasks: tasks
        )
    }
    
    // MARK: - Offline Processing (Fallback)
    
    private func processOffline(content: String) -> AIProcessingResult {
        let summary = generateSummary(from: content)
        let tasks = extractTasks(from: content)
        
        return AIProcessingResult(
            summary: summary,
            keyTopics: nil,
            extractedTasks: tasks
        )
    }
    
    // MARK: - Agent 1: Summary Generation
    
    private func generateSummary(from content: String) -> String? {
        guard content.count >= minContentForSummary else { return nil }
        
        let sentences = content
            .components(separatedBy: CharacterSet(charactersIn: ".!?"))
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        
        guard !sentences.isEmpty else { return nil }
        
        // Take first 2 sentences or 150 chars as summary
        let summaryParts = sentences.prefix(2)
        var summary = summaryParts.joined(separator: ". ")
        
        if summary.count > 150 {
            summary = String(summary.prefix(147)) + "..."
        } else if !summary.hasSuffix(".") {
            summary += "."
        }
        
        return summary
    }
    
    // MARK: - Agent 3: Task Extraction with Priority
    
    private func extractTasks(from content: String) -> [AIExtractedTask] {
        // Split by newlines and common delimiters
        let lines = content
            .components(separatedBy: CharacterSet.newlines)
            .flatMap { $0.components(separatedBy: ";") }
            .map { cleanTaskLine($0) }
            .filter { $0.count >= 3 }
        
        var tasks: [AIExtractedTask] = []
        
        for line in lines {
            let priority = calculatePriority(for: line)
            let task = AIExtractedTask(
                title: line,
                priority: priority,
                rationale: getPriorityRationale(priority)
            )
            tasks.append(task)
        }
        
        // Sort by priority (1 = highest)
        return tasks.sorted { $0.priority < $1.priority }
    }
    
    private func cleanTaskLine(_ line: String) -> String {
        var cleaned = line.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Remove common prefixes
        let prefixes = ["- ", "• ", "* ", "→ ", ">> ", "[ ] ", "[x] ", "☐ ", "☑ "]
        for prefix in prefixes {
            if cleaned.hasPrefix(prefix) {
                cleaned = String(cleaned.dropFirst(prefix.count))
            }
        }
        
        // Remove numbered prefixes like "1. ", "2) "
        if let regex = try? NSRegularExpression(pattern: #"^\d+[\.\)]\s*"#) {
            let range = NSRange(cleaned.startIndex..., in: cleaned)
            cleaned = regex.stringByReplacingMatches(in: cleaned, range: range, withTemplate: "")
        }
        
        // Capitalize first letter
        if let first = cleaned.first {
            cleaned = first.uppercased() + cleaned.dropFirst()
        }
        
        return cleaned.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    // MARK: - Priority Calculation (1-4 scale)
    // 1 = Highest potential/urgency
    // 4 = Lowest priority
    
    private func calculatePriority(for text: String) -> Int {
        let lowercased = text.lowercased()
        var score = 0
        
        // Urgency indicators (+3)
        let urgentKeywords = ["urgent", "asap", "immediately", "deadline", "today", "pilne", "natychmiast", "deadline", "dzisiaj", "teraz"]
        if urgentKeywords.contains(where: { lowercased.contains($0) }) {
            score += 3
        }
        
        // Important indicators (+2)
        let importantKeywords = ["important", "critical", "must", "need", "essential", "ważne", "krytyczne", "musi", "potrzeba", "konieczne"]
        if importantKeywords.contains(where: { lowercased.contains($0) }) {
            score += 2
        }
        
        // High value indicators (+2)
        let valueKeywords = ["client", "customer", "money", "revenue", "deal", "klient", "pieniądze", "przychód", "umowa"]
        if valueKeywords.contains(where: { lowercased.contains($0) }) {
            score += 2
        }
        
        // Actionable verbs (+1)
        let actionVerbs = ["call", "send", "email", "meet", "review", "finish", "complete", "zadzwoń", "wyślij", "spotkaj", "sprawdź", "skończ"]
        if actionVerbs.contains(where: { lowercased.contains($0) }) {
            score += 1
        }
        
        // Convert score to 1-4 priority
        switch score {
        case 5...: return 1  // Highest priority
        case 3...4: return 2
        case 1...2: return 3
        default: return 4    // Lowest priority
        }
    }
    
    private func getPriorityRationale(_ priority: Int) -> String {
        switch priority {
        case 1: return "High urgency or business impact"
        case 2: return "Important task with clear value"
        case 3: return "Standard task"
        default: return "Can be done when time allows"
        }
    }
}
