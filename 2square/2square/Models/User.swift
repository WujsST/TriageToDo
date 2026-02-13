import Foundation

/// User model representing authenticated user from Clerk
struct User: Codable, Identifiable {
    let id: String  // Clerk user ID
    let email: String
    let firstName: String?
    let lastName: String?
    let createdAt: Date
    let updatedAt: Date?

    enum CodingKeys: String, CodingKey {
        case id
        case email
        case firstName = "first_name"
        case lastName = "last_name"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
