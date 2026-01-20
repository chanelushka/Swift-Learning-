//
//  Item.swift
//  learning
//
//  Created by Chanelushka … on 1/7/R8.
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
