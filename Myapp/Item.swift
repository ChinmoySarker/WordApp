//
//  Item.swift
//  Myapp
//
//  Created by Dey 2 on 29/7/25.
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
