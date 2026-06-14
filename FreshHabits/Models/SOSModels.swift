import Foundation

// MARK: - SOS Challenge Model
struct SOSChallenge: Codable, Identifiable {
    var id: String { title }
    let title: String
    let description: String
    let durationMinutes: Int
    let category: String
    let instructions: [String]
    
    enum CodingKeys: String, CodingKey {
        case title
        case description
        case durationMinutes = "duration_minutes"
        case category
        case instructions
    }
}

// MARK: - Networking Payload Schemas
struct HabitRequestSchema: Codable {
    let id: String
    let title: String
    let category: String
}

struct ChallengeRequestSchema: Codable {
    let userId: String
    let habits: [HabitRequestSchema]?
}
