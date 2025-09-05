//
//  ContentView.swift
//  Alphabetizer
//
//  Created by Ahmet Büyükçelik on 20.07.2025.
//

import SwiftUI

struct ContentView: View {
    @Environment(Alphabetizer.self) private var alphabetizer
    
    var body: some View {
        VStack(spacing: 20) {
            ScoreView()
            
            DifficultySelector()
            
            MessageView()
            
            Spacer()
            
            WordCanvas()
            
            Spacer()
            
            SubmitButton()
        }
        .padding(.top, 50)
        .alert("Set Mastered!", isPresented: masteryAlertBinding) {
            Button("OK", action: {})
        } message: {
            Text("You have mastered this vocabulary set!")
        }
        .alert("All Sets Mastered!", isPresented: allMasteredAlertBinding) {
            Button("OK", action: {})
        } message: {
            Text("Congratulations! You have mastered all vocabulary sets in the app.")
        }
    }
    
    private var masteryAlertBinding: Binding<Bool> {
        Binding(
            get: { alphabetizer.showMasteryAlert },
            set: { alphabetizer.showMasteryAlert = $0 }
        )
    }
    
    private var allMasteredAlertBinding: Binding<Bool> {
        Binding(
            get: { alphabetizer.showAllMasteredAlert },
            set: { alphabetizer.showAllMasteredAlert = $0 }
        )
    }
}

#Preview {
    ContentView()
        .environment(Alphabetizer())
}
