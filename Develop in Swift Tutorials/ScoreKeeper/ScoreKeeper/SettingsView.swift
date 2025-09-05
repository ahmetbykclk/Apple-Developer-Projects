//
//  SettingsView.swift
//  ScoreKeeper
//
//  Created by Ahmet Büyükçelik on 9.07.2025.
//

import SwiftUI

struct SettingsView: View {
    @Binding var doesHighestScoreWin: Bool
    @Binding var startingPoints: Int
    @Binding var maxRounds: Int
    @Binding var winningPointTotal: Int
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Game Rules")
                .font(.headline)
            
            Divider()
            
            Picker("Win condition", selection: $doesHighestScoreWin) {
                Text("Highest score wins").tag(true)
                Text("Lowest score wins").tag(false)
            }
            
            Picker("Starting points", selection: $startingPoints) {
                Text("0 starting points").tag(0)
                Text("10 starting point").tag(10)
                Text("20 starting points").tag(20)
            }
            
            Picker("Max rounds", selection: $maxRounds) {
                ForEach(1..<11) { round in
                    Text("\(round) rounds").tag(round)
                }
            }
            
            Picker("Winning point total", selection: $winningPointTotal) {
                ForEach([5, 10, 15, 20, 25], id: \.self) { points in
                    Text("\(points) points").tag(points)
                }
            }
        }
        .padding()
        .background(.thinMaterial, in: .rect(cornerRadius: 10.0))
    }
}

#Preview {
    @Previewable @State var doesHighestScoreWin = true
    @Previewable @State var startingPoints = 10
    @Previewable @State var maxRounds = 5
    @Previewable @State var winningPointTotal = 15
    SettingsView(doesHighestScoreWin: $doesHighestScoreWin, startingPoints: $startingPoints, maxRounds: $maxRounds, winningPointTotal: $winningPointTotal)
}
