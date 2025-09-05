//
//  ContentView.swift
//  DiceRoller
//
//  Created by Ahmet Büyükçelik on 2.07.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var numberOfDice: Int = 1
    @State private var diceSides: Int = 6
    @State private var diceList: [Dice] = [Dice(sides: 6)]
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Dice Roller")
                .font(.largeTitle.lowercaseSmallCaps().bold())
                .foregroundStyle(.white)
            
            Picker("Dice Type", selection: $diceSides) {
                ForEach([4, 6, 8, 12, 20], id: \.self) { sides in
                    Text("\(sides)-sided").tag(sides)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .onChange(of: diceSides) { _, newSides in
                diceList = diceList.map { _ in Dice(sides: newSides) }
            }
            
            ScrollView(.horizontal) {
                HStack {
                    ForEach($diceList) { $dice in
                        DiceView(dice: $dice)
                    }
                }
                .padding()
            }
            
            HStack {
                Button("Remove Dice", systemImage: "minus.circle.fill") {
                    withAnimation {
                        if !diceList.isEmpty {
                            diceList.removeLast()
                        }
                    }
                }
                .disabled(diceList.count <= 1)
                
                Button("Add Dice", systemImage: "plus.circle.fill") {
                    withAnimation {
                        diceList.append(Dice(sides: diceSides))
                    }
                }
                .disabled(diceList.count >= 5)
            }
            .labelStyle(.iconOnly)
            .font(.title)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.appBackground)
        .tint(.white)
    }
}

#Preview {
    ContentView()
}
