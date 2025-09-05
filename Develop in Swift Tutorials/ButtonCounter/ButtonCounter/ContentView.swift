//
//  ContentView.swift
//  ButtonCounter
//
//  Created by Ahmet Büyükçelik on 2.07.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var count: Int = 0
    
    var body: some View {
        VStack {
            Text("Counter: \(count)")
                .font(.largeTitle)
                .padding()
            
            HStack {
                Button("Decrease", systemImage: "minus.square.fill") {
                    count -= 1
                }
                .labelStyle(.iconOnly)
                .font(.largeTitle)
                .padding()
                .tint(.red)
                
                Button("Increase", systemImage: "plus.square.fill") {
                    count += 1
                }
                .labelStyle(.iconOnly)
                .font(.largeTitle)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
