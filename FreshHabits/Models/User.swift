import Foundation
import SwiftData

@Model
final class User {
    @Attribute(.unique) var id: String
    var quitDate: Date
    var currentLevel: Int
    
    init(id: String = UUID().uuidString, quitDate: Date = Date(), currentLevel: Int = 1) {
        self.id = id
        self.quitDate = quitDate
        self.currentLevel = currentLevel
    }
    
    // Business Logic Helpers (Computed Properties)
    var secondsSinceQuitting: TimeInterval {
        Date().timeIntervalSince(quitDate)
    }
    
    var daysSinceQuitting: Double {
        max(0.0, secondsSinceQuitting / (24 * 60 * 60))
    }
}
