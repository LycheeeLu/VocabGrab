//
//  Item.swift
//  VocabGrab
//
//  Created by Jie Lu on 6.1.2026.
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
