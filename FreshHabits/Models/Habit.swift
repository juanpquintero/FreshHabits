import Foundation
import SwiftData

@Model
final class Habit {
    @Attribute(.unique) var id: String
    var userId: String
    var title: String
    var category: String
    var isActive: Bool
    
    init(id: String = UUID().uuidString, userId: String = "local-user", title: String, category: String, isActive: Bool = true) {
        self.id = id
        self.userId = userId
        self.title = title
        self.category = category
        self.isActive = isActive
    }
}
