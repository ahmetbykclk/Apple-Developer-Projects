//
//  ContentView.swift
//  OnboardingFlow
//
//  Created by Ahmet Büyükçelik on 1.07.2025.
//

import SwiftUI

let gradientColors: [Color] = [
    .gradientTop,
    .gradientBottom
]

struct ContentView: View {
    var body: some View {
        TabView {
            WelcomePage()
            
            FeaturesPage()
            
            GetStarted()
        }
        .background(Gradient(colors: gradientColors))
        .tabViewStyle(.page)
        .foregroundStyle(.white)
    }
}

#Preview {
    ContentView()
}
