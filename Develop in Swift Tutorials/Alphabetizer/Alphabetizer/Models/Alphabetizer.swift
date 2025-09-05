//
//  Alphabetizer.swift
//  Alphabetizer
//
//  Created by Ahmet Büyükçelik on 20.07.2025.
//

import Foundation

enum Difficulty: String, CaseIterable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"
}

@Observable
class Alphabetizer {
    private let tileCount = 3
    private(set) var vocab: Vocabulary
    
    var tiles = [Tile]()
    var score = 0
    var message: Message = .instructions
    var attempts = 0
    var wins = 0
    
    var winPercentage: Int {
        guard attempts > 0 else { return 0 }
        return Int((Double(wins) / Double(attempts)) * 100)
    }
    
    private let allVocabularies: [Vocabulary] = [
        .landAnimals,
        .oceanAnimals
    ]
    
    private(set) var mastery: [Vocabulary: (consecutiveWins: Int, mastered: Bool)] = [:]
    private var currentVocabIndex = 0
    
    var difficulty: Difficulty = .easy
    
    var showMasteryAlert = false
    var showAllMasteredAlert = false
    
    init(vocab: Vocabulary = .landAnimals) {
        self.vocab = vocab
        for v in allVocabularies {
            mastery[v] = (0, false)
        }
        startNewGame()
    }
    
    func submit() {
        let userSortedTiles = tiles.sorted {
            $0.position.x < $1.position.x
        }
        let alphabeticallySortedTiles = tiles.sorted {
            $0.word.lexicographicallyPrecedes($1.word)
        }
        let isAlphabetized = userSortedTiles == alphabeticallySortedTiles
        
        attempts += 1
        
        if isAlphabetized {
            score += 1
            wins += 1
            
            if let current = mastery[vocab], !current.mastered {
                let newConsecutive = current.consecutiveWins + 1
                if newConsecutive >= 3 {
                    mastery[vocab] = (3, true)
                    showMasteryAlert = true
                } else {
                    mastery[vocab] = (newConsecutive, false)
                }
            }
        } else {
            switch difficulty {
            case .easy:
                break
            case .medium, .hard:
                score = max(0, score - 1)
            }
            if let current = mastery[vocab], !current.mastered {
                mastery[vocab] = (0, false)
            }
        }
        
        message = isAlphabetized ? .youWin : .tryAgain
        
        for (tile, correctTile) in zip(userSortedTiles, alphabeticallySortedTiles) {
            let tileIsAlphabetized = tile == correctTile
            tile.flipped = tileIsAlphabetized
        }
        
        Task { @MainActor in
            try await Task.sleep(for: .seconds(2))
            
            if isAlphabetized {
                if showMasteryAlert {
                    if allVocabularies.allSatisfy({ mastery[$0]?.mastered == true }) {
                        showAllMasteredAlert = true
                    }
                }
                startNewGame()
            }
            
            for tile in tiles {
                tile.flipped = false
            }
            message = .instructions
        }
    }
    
    private func startNewGame() {
        let unmastered = allVocabularies.filter { mastery[$0]?.mastered == false }
        if unmastered.isEmpty {
            vocab = allVocabularies.first!
        } else {
            currentVocabIndex = (currentVocabIndex + 1) % unmastered.count
            vocab = unmastered[currentVocabIndex]
        }
        let newWords = vocab.selectRandomWords(count: tileCount)
        if tiles.isEmpty {
            for word in newWords {
                tiles.append(Tile(word: word))
            }
        } else {
            for (tile, word) in zip(tiles, newWords) {
                tile.word = word
            }
        }
    }
    
    func setDifficulty(_ newDifficulty: Difficulty) {
        difficulty = newDifficulty
    }
}
