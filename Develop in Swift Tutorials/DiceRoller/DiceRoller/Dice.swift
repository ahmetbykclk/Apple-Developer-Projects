//
//  Dice.swift
//  DiceRoller
//
//  Created by Ahmet Büyükçelik on 9.07.2025.
//

import Foundation

struct Dice: Identifiable {
    let id = UUID()
    let sides: Int
    var rolledValue: Int
    
    init(sides: Int) {
        self.sides = sides
        self.rolledValue = Int.random(in: 1...sides)
    }
    
    mutating func roll() {
        rolledValue = Int.random(in: 1...sides)
    }
}
