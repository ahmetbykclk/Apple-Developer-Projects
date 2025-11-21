//
//  Terrain.swift
//  TrailAnalyzer
//
//  Created by Ahmet Büyükçelik on 20.11.2025.
//

import Foundation

enum Terrain: String, Identifiable, CaseIterable {
    case paved
    case dirt
    case rocky
    case sandy
    
    var id: String {
        rawValue
    }
}
