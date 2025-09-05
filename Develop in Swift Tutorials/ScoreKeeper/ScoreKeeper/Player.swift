//
//  Player.swift
//  ScoreKeeper
//
//  Created by Ahmet Büyükçelik on 6.07.2025.
//

import Foundation

struct Player: Identifiable {
    let id = UUID()
    var name: String
    var score: Int
}

extension Player: Equatable {
    static func ==(lhs: Player, rhs: Player) -> Bool {
        lhs.name == rhs.name && lhs.score == rhs.score
    }
}
