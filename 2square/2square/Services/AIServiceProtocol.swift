import Foundation

protocol AIServiceProtocol {
    func extractTasks(from text: String) async throws -> [ExtractedTask]
}
