//
//  ContentView.swift
//  MyselfInSixWords
//
//  Created by Ahmet Büyükçelik on 1.07.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            HStack {
                Text("Ahmet")
                    .padding()
                    .background(Color.blue)
                
                Text("24 years old")
                    .padding()
                    .background(Color.yellow)
                
                Text("Computer engineer")
                    .padding()
                    .background(Color.cyan)
            }
            
            HStack {
                Text("Unemployed")
                    .padding()
                    .background(Color.indigo)
                
                Text("Developing an app for appstore")
                    .padding()
                    .background(Color.mint)
                
                Text("Loves fenerbahçe")
                    .padding()
                    .background(Color.orange)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
