//
//  OpenAIService.swift
//  2square
//
//  AI Agents for task extraction and summary generation using OpenAI Structured Outputs
//

import Foundation

/// Service for GPT-based AI processing with Structured Outputs
class OpenAIService {
    
    // MARK: - Configuration
    
    private let apiURL = URL(string: "https://api.openai.com/v1/chat/completions")!
    private let model = "gpt-4o-mini"
    
    private var apiKey: String? {
        Config.openAIAPIKey
    }
    
    var isConfigured: Bool {
        Config.isOpenAIConfigured
    }
    
    // MARK: - Agent 1: Task Extraction
    
    /// Extract actionable tasks from note content using Structured Outputs
    func extractTasks(from content: String) async throws -> [AIExtractedTask] {
        guard let apiKey = apiKey, !apiKey.isEmpty else {
            throw OpenAIError.apiKeyNotConfigured
        }
        
        let systemPrompt = """
        You are a task extraction agent for a productivity app. Analyze the user's note and extract actionable tasks.
        
        LANGUAGE RULE (CRITICAL):
        - ALWAYS respond in the SAME language as the input note
        - Polish input → Polish task titles and rationales
        - English input → English task titles and rationales
        
        PRIORITY SYSTEM (Eisenhower Matrix):
        - 1 = URGENT & IMPORTANT: Deadlines today/tomorrow, emergencies, critical blockers
        - 2 = IMPORTANT but not urgent: High-value work, client deliverables, strategic tasks
        - 3 = URGENT but not important: Routine requests, minor deadlines
        - 4 = Neither: Nice-to-have, someday/maybe tasks
        
        RULES:
        - Extract only actionable items (verbs: call, send, review, create, finish, etc.)
        - Title: Clear, concise, max 100 characters, start with action verb
        - Rationale: Brief explanation why this priority (1 sentence)
        - If no actionable tasks found, return empty tasks array
        """
        
        let responseFormat: [String: Any] = [
            "type": "json_schema",
            "json_schema": [
                "name": "task_extraction",
                "strict": true,
                "schema": [
                    "type": "object",
                    "properties": [
                        "tasks": [
                            "type": "array",
                            "items": [
                                "type": "object",
                                "properties": [
                                    "title": ["type": "string"],
                                    "priority": ["type": "integer"],
                                    "rationale": ["type": "string"]
                                ],
                                "required": ["title", "priority", "rationale"],
                                "additionalProperties": false
                            ]
                        ]
                    ],
                    "required": ["tasks"],
                    "additionalProperties": false
                ]
            ]
        ]
        
        let requestBody: [String: Any] = [
            "model": model,
            "messages": [
                ["role": "system", "content": systemPrompt],
                ["role": "user", "content": "Extract tasks from this note:\n\n\(content)"]
            ],
            "response_format": responseFormat,
            "temperature": 0.2,
            "max_tokens": 1500
        ]
        
        let responseData = try await makeRequest(body: requestBody, apiKey: apiKey)
        let gptResponse = try JSONDecoder().decode(GPTResponse.self, from: responseData)
        
        guard let responseContent = gptResponse.choices.first?.message.content,
              let jsonData = responseContent.data(using: .utf8) else {
            return []
        }
        
        let extractionResponse = try JSONDecoder().decode(TaskExtractionResponse.self, from: jsonData)
        
        return extractionResponse.tasks.map { task in
            AIExtractedTask(
                title: task.title,
                priority: min(4, max(1, task.priority)),
                rationale: task.rationale
            )
        }
    }
    
    // MARK: - Agent 2: Summary Generation
    
    /// Generate a structured summary of the note content using Structured Outputs
    func generateSummary(from content: String) async throws -> SummaryResult? {
        guard let apiKey = apiKey, !apiKey.isEmpty else {
            throw OpenAIError.apiKeyNotConfigured
        }
        
        guard content.count >= 100 else {
            return nil
        }
        
        let systemPrompt = """
        You are a summarization agent for a productivity app. Create a concise summary of the user's note.
        
        LANGUAGE RULE (CRITICAL):
        - ALWAYS respond in the SAME language as the input note
        - Polish input → Polish summary and key_topics
        - English input → English summary and key_topics
        
        RULES:
        - Summary: 1-2 sentences, max 150 characters, capture the main point
        - Key topics: Extract 2-5 main topics/themes as short phrases (2-4 words each)
        - Tone: Professional, clear, actionable
        """
        
        let responseFormat: [String: Any] = [
            "type": "json_schema",
            "json_schema": [
                "name": "note_summary",
                "strict": true,
                "schema": [
                    "type": "object",
                    "properties": [
                        "summary": ["type": "string"],
                        "key_topics": [
                            "type": "array",
                            "items": ["type": "string"]
                        ]
                    ],
                    "required": ["summary", "key_topics"],
                    "additionalProperties": false
                ]
            ]
        ]
        
        let requestBody: [String: Any] = [
            "model": model,
            "messages": [
                ["role": "system", "content": systemPrompt],
                ["role": "user", "content": "Summarize this note:\n\n\(content)"]
            ],
            "response_format": responseFormat,
            "temperature": 0.3,
            "max_tokens": 300
        ]
        
        let responseData = try await makeRequest(body: requestBody, apiKey: apiKey)
        let gptResponse = try JSONDecoder().decode(GPTResponse.self, from: responseData)
        
        guard let responseContent = gptResponse.choices.first?.message.content,
              let jsonData = responseContent.data(using: .utf8) else {
            return nil
        }
        
        let summaryResponse = try JSONDecoder().decode(SummaryResponse.self, from: jsonData)
        
        return SummaryResult(
            summary: summaryResponse.summary,
            keyTopics: summaryResponse.keyTopics
        )
    }
    
    // MARK: - Network Helper
    
    private func makeRequest(body: [String: Any], apiKey: String) async throws -> Data {
        var request = URLRequest(url: apiURL)
        request.httpMethod = "POST"
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONSerialization.data(withJSONObject: body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw OpenAIError.invalidResponse
        }
        
        guard httpResponse.statusCode == 200 else {
            let errorMessage = String(data: data, encoding: .utf8) ?? "Unknown error"
            throw OpenAIError.apiError(statusCode: httpResponse.statusCode, message: errorMessage)
        }
        
        return data
    }
}

// MARK: - Structured Output Response Models

private struct GPTResponse: Codable {
    let choices: [Choice]
    
    struct Choice: Codable {
        let message: Message
    }
    
    struct Message: Codable {
        let content: String
    }
}

private struct TaskExtractionResponse: Codable {
    let tasks: [ExtractedTaskItem]
}

private struct ExtractedTaskItem: Codable {
    let title: String
    let priority: Int
    let rationale: String
}

private struct SummaryResponse: Codable {
    let summary: String
    let keyTopics: [String]
    
    enum CodingKeys: String, CodingKey {
        case summary
        case keyTopics = "key_topics"
    }
}

// MARK: - Public Result Types

struct SummaryResult {
    let summary: String
    let keyTopics: [String]
}

// MARK: - Errors

enum OpenAIError: LocalizedError {
    case apiKeyNotConfigured
    case invalidResponse
    case apiError(statusCode: Int, message: String)
    
    var errorDescription: String? {
        switch self {
        case .apiKeyNotConfigured:
            return "OpenAI API key is not configured"
        case .invalidResponse:
            return "Invalid response from OpenAI API"
        case .apiError(let statusCode, let message):
            return "OpenAI API error (\(statusCode)): \(message)"
        }
    }
}
