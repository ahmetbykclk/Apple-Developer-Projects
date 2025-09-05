//
//  Scoreboard.swift
//  ScoreKeeper
//
//  Created by Ahmet Büyükçelik on 9.07.2025.
//

import Foundation

struct Scoreboard {
    var players: [Player] = [Player(name: "Elisha", score: 0),
                             Player(name: "Andre", score: 0),
                             Player(name: "Jasmine", score: 0)]
    
    var state = GameState.setup
    var doesHighestScoreWin = true
    var maxRounds: Int = 5
    var currentRound: Int = 0
    var winningPointTotal: Int = 10
    
    var winners: [Player] {
        guard state == .gameOver else { return [] }
        let winningScore = doesHighestScoreWin
        ? players.map(\.score).max() ?? 0
        : players.map(\.score).min() ?? 0
        return players.filter { $0.score == winningScore }
    }
    
    mutating func resetScores(to newValue: Int) {
        for index in 0..<players.count {
            players[index].score = newValue
        }
        currentRound = 0
    }
    
    mutating func incrementRound() {
        currentRound += 1
        if currentRound >= maxRounds {
            state = .gameOver
        }
    }
    
    mutating func checkWinningScoreReached() {
        guard state == .playing else { return }
        for player in players {
            if doesHighestScoreWin {
                if player.score >= winningPointTotal {
                    state = .gameOver
                    return
                }
            } else {
                if player.score <= winningPointTotal {
                    state = .gameOver
                    return
                }
            }
        }
    }
}
