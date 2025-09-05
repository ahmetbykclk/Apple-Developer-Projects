//
//  ContentView.swift
//  ChatPrototype
//
//  Created by Ahmet Büyükçelik on 1.07.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 25) {
            
            ChatBubble(isYou: true, text: "Knock, knock", color: .yellow)
            
            ChatBubble(isYou: false, text: "Who's there?", color: .blue)
            
            ChatBubble(isYou: true, text: "Joe", color: .gray)
            
            ChatBubble(isYou: false, text: "Joe who?", color: .red)
            
            ChatBubble(isYou: true, text: "Joe mama", color: .green)
            
        }
        .padding()
    }
}

struct ChatBubble: View {
    let isYou: Bool
    let text: String
    let color: Color
    
    var body: some View {
        HStack {
            if isYou {
                Text(text)
                    .padding()
                    .background(color, in: RoundedRectangle(cornerRadius: 8))
                    .shadow(radius: 8)
                Spacer()
            } else {
                Spacer()
                Text(text)
                    .padding()
                    .background(color, in: RoundedRectangle(cornerRadius: 8))
                    .shadow(radius: 8)
            }
        }
    }
}

#Preview {
    ContentView()
}
