//
//  WhisperService.swift
//  2square
//
//  OpenAI Whisper API integration for audio transcription
//

import Foundation

/// Service for transcribing audio using OpenAI Whisper API
class WhisperService {

    // MARK: - Configuration

    private var apiKey: String? {
        Config.openAIAPIKey
    }
    
    var isConfigured: Bool {
        Config.isOpenAIConfigured
    }

    private let apiURL = URL(string: "https://api.openai.com/v1/audio/transcriptions")!

    // MARK: - Public Methods

    /// Transcribe audio file to text using OpenAI Whisper API
    /// - Parameter audioURL: URL to the audio file (m4a, mp3, wav, etc.)
    /// - Returns: Transcribed text
    func transcribe(audioURL: URL) async throws -> String {
        // Check if API key is configured
        guard let apiKey = apiKey, !apiKey.isEmpty else {
            // Return placeholder when API is not configured
            return "[Whisper API not configured - Audio file: \(audioURL.lastPathComponent)]"
        }

        // Read audio file data
        let audioData = try Data(contentsOf: audioURL)
        if audioData.isEmpty {
            throw WhisperError.invalidResponse
        }

        // Create multipart form request
        var request = URLRequest(url: apiURL)
        request.httpMethod = "POST"
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")

        var body = Data()

        // Add model parameter
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"model\"\r\n\r\n".data(using: .utf8)!)
        body.append("whisper-1\r\n".data(using: .utf8)!)

        // Add audio file
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        let filename = audioURL.lastPathComponent
        let contentType = mimeType(for: audioURL)
        body.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: \(contentType)\r\n\r\n".data(using: .utf8)!)
        body.append(audioData)
        body.append("\r\n".data(using: .utf8)!)

        // Language auto-detection (Whisper handles multilingual well)
        // Uncomment to force specific language:
        // body.append("--\(boundary)\r\n".data(using: .utf8)!)
        // body.append("Content-Disposition: form-data; name=\"language\"\r\n\r\n".data(using: .utf8)!)
        // body.append("pl\r\n".data(using: .utf8)!)

        // Close boundary
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)

        request.httpBody = body

        // Make request
        let (data, response) = try await URLSession.shared.data(for: request)

        // Check response status
        guard let httpResponse = response as? HTTPURLResponse else {
            throw WhisperError.invalidResponse
        }

        guard httpResponse.statusCode == 200 else {
            let errorMessage = String(data: data, encoding: .utf8) ?? "Unknown error"
            throw WhisperError.apiError(statusCode: httpResponse.statusCode, message: errorMessage)
        }

        // Parse response
        let result = try JSONDecoder().decode(WhisperResponse.self, from: data)
        return result.text
    }

    private func mimeType(for url: URL) -> String {
        switch url.pathExtension.lowercased() {
        case "wav":
            return "audio/wav"
        case "mp3", "mpeg", "mpga":
            return "audio/mpeg"
        case "mp4", "m4a":
            return "audio/m4a"
        case "webm":
            return "audio/webm"
        case "ogg", "oga":
            return "audio/ogg"
        case "flac":
            return "audio/flac"
        default:
            return "audio/m4a"
        }
    }
}

// MARK: - Response Models

struct WhisperResponse: Codable {
    let text: String
}

// MARK: - Errors

enum WhisperError: LocalizedError {
    case apiKeyNotConfigured
    case invalidResponse
    case apiError(statusCode: Int, message: String)

    var errorDescription: String? {
        switch self {
        case .apiKeyNotConfigured:
            return "OpenAI API key is not configured"
        case .invalidResponse:
            return "Invalid response from Whisper API"
        case .apiError(let statusCode, let message):
            return "Whisper API error (\(statusCode)): \(message)"
        }
    }
}
