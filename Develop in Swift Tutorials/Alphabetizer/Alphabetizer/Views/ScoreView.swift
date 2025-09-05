//
//  ScoreView.swift
//  Alphabetizer
//
//  Created by Ahmet Büyükçelik on 20.07.2025.
//

import SwiftUI

struct ScoreView: View {
    @Environment(Alphabetizer.self) private var alphabetizer
    
    var body: some View {
        Text("Score: \(alphabetizer.score)")
            .font(.largeTitle)
            .foregroundStyle(Color.purple)
            .bold()
        
        Text("Win %: \(alphabetizer.winPercentage)")
            .font(.title2)
            .foregroundStyle(Color.purple)
    }
}

#Preview {
    ScoreView()
        .environment(Alphabetizer())
}
