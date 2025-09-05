//
//  Gift.swift
//  Birthdays
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import Foundation
import SwiftData

@Model
class Gift {
    var title: String
    var notes: String
    var isPurchased: Bool
    
    init(title: String, notes: String = "", isPurchased: Bool = false) {
        self.title = title
        self.notes = notes
        self.isPurchased = isPurchased
    }
} 
