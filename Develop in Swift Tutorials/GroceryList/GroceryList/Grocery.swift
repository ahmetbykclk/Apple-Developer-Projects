//
//  Grocery.swift
//  GroceryList
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import Foundation
import SwiftData

@Model
class Grocery {
    var name: String
    var isChecked: Bool
    
    init(name: String, isChecked: Bool = false) {
        self.name = name
        self.isChecked = isChecked
    }
}
