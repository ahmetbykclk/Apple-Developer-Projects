//
//  DiceView.swift
//  DiceRoller
//
//  Created by Ahmet Büyükçelik on 2.07.2025.
//

import SwiftUI

struct DiceView: View {
    @Binding var dice: Dice
    
    var body: some View {
        Button {
            withAnimation {
                dice.roll()
            }
        } label: {
            VStack {
                if dice.sides == 6 {
                    Image(systemName: "die.face.\(dice.rolledValue).fill")
                        .resizable()
                        .aspectRatio(1, contentMode: .fit)
                        .frame(maxWidth: 100, maxHeight: 100)
                        .foregroundStyle(.black, .white)
                } else {
                    Text("\(dice.rolledValue)")
                        .font(.largeTitle.bold())
                        .frame(width: 100, height: 100)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.black, lineWidth: 2))
                        .foregroundStyle(.black)
                }
            }
        }
    }
}

