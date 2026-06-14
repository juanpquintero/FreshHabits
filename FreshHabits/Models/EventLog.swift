import Foundation
import SwiftData

enum EventLogType: String, Codable {
    case victory = "victory"
    case relapse = "relapse"
}

@Model
final class EventLog {
    @Attribute(.unique) var id: String
    var userId: String
    var timestamp: Date
    var eventTypeString: String
    var triggerContext: String
    var aiChallengeCompleted: Bool
    
    // Computed helper property to use type-safe enum in Swift code
    var eventType: EventLogType {
        get {
            EventLogType(rawValue: eventTypeString) ?? .victory
        }
        set {
            eventTypeString = newValue.rawValue
        }
    }
    
    init(id: String = UUID().uuidString, userId: String = "local-user", timestamp: Date = Date(), eventType: EventLogType, triggerContext: String = "", aiChallengeCompleted: Bool = false) {
        self.id = id
        self.userId = userId
        self.timestamp = timestamp
        self.eventTypeString = eventType.rawValue
        self.triggerContext = triggerContext
        self.aiChallengeCompleted = aiChallengeCompleted
    }
}
