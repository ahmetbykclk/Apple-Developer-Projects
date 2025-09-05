//
//  Pal.swift
//  Pick-a-Pal
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import Foundation
import SwiftData

@Model
class Pal {
    var name: String
    
    init(name: String) {
        self.name = name
    }
}
