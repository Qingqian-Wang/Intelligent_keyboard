//
//  Item.swift
//  app
//
//  Created by 王清乾 on 2025/8/28.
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
