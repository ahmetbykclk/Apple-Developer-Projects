//
//  ScoreKeeperTests.swift
//  ScoreKeeperTests
//
//  Created by Ahmet Büyükçelik on 9.07.2025.
//

import Testing
@testable import ScoreKeeper

struct ScoreKeeperTests {
    
    @Test("Reset player scores", arguments: [0, 10, 20])
    func resetScores(to newValue: Int) async throws {
        var scoreboard = Scoreboard(players: [
            Player(name: "Elisha", score: 0),
            Player(name: "Andre", score: 5)
        ])
        scoreboard.resetScores(to: newValue)
        
        for player in scoreboard.players {
            #expect(player.score == newValue)
        }
    }
    
    @Test("Highest score wins")
    func highestScoreWins() {
        let scoreboard = Scoreboard(
            players: [
                Player(name: "Elisha", score: 0),
                Player(name: "Andre", score: 4)
            ],
            state: .gameOver,
            doesHighestScoreWin: true
        )
        let winners = scoreboard.winners
        #expect(winners == [Player(name: "Andre", score: 4)])
        
    }
    
    @Test("Lowest score wins")
    func lowestScoreWins() {
        let scoreboard = Scoreboard(
            players: [
                Player(name: "Elisha", score: 0),
                Player(name: "Andre", score: 4)
            ],
            state: .gameOver,
            doesHighestScoreWin: false
        )
        let winners = scoreboard.winners
        #expect(winners == [Player(name: "Elisha", score: 0)])
    }
    
    @Test("Multiple winners with equal highest score")
    func multipleWinners() {
        let scoreboard = Scoreboard(
            players: [
                Player(name: "Elisha", score: 10),
                Player(name: "Andre", score: 10),
                Player(name: "Jasmine", score: 5)
            ],
            state: .gameOver,
            doesHighestScoreWin: true
        )
        let winners = scoreboard.winners
        #expect(winners.count == 2)
        #expect(winners.contains(Player(name: "Elisha", score: 10)))
        #expect(winners.contains(Player(name: "Andre", score: 10)))
    }
    
    @Test("Game ends after reaching max rounds")
    func gameEndsAfterMaxRounds() {
        var scoreboard = Scoreboard(
            players: [
                Player(name: "Elisha", score: 0),
                Player(name: "Andre", score: 0)
            ],
            state: .playing,
            doesHighestScoreWin: true,
            maxRounds: 3
        )
        
        scoreboard.incrementRound()
        #expect(scoreboard.state == .playing)
        
        scoreboard.incrementRound()
        #expect(scoreboard.state == .playing)
        
        scoreboard.incrementRound()
        #expect(scoreboard.state == .gameOver)
    }
    
    @Test("Game ends when player reaches winning score")
    func gameEndsOnWinningScore() {
        var scoreboard = Scoreboard(
            players: [
                Player(name: "Elisha", score: 5),
                Player(name: "Andre", score: 9)
            ],
            state: .playing,
            doesHighestScoreWin: true,
            winningPointTotal: 10
        )
        
        scoreboard.players[1].score = 10
        scoreboard.checkWinningScoreReached()
        
        #expect(scoreboard.state == .gameOver)
    }
    
}
