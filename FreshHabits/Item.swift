//
//  Item.swift
//  FreshHabits
//
//  Created by Juan Quintero on 1/06/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
