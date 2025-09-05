//
//  DifficultySelector.swift
//  Alphabetizer
//
//  Created by Ahmet Büyükçelik on 20.07.2025.
//

import SwiftUI

struct DifficultySelector: View {
    @Environment(Alphabetizer.self) private var alphabetizer
    
    var body: some View {
        Picker("Difficulty", selection: binding) {
            ForEach(Difficulty.allCases, id: \.self) { mode in
                Text(mode.rawValue)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal)
    }
    
    private var binding: Binding<Difficulty> {
        Binding(
            get: { alphabetizer.difficulty },
            set: { alphabetizer.difficulty = $0 }
        )
    }
} 
