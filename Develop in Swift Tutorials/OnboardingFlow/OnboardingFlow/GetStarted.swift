//
//  GetStarted.swift
//  OnboardingFlow
//
//  Created by Ahmet Büyükçelik on 1.07.2025.
//

import SwiftUI

struct GetStarted: View {
    var body: some View {
        VStack {
            Text("Let's Get Started")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding(.bottom)
            
            Button("Start") {
                print("Start button clicked.")
            }
            .padding()
            .background {
                RoundedRectangle(cornerRadius: 12)
                    .foregroundStyle(.tint)
                    .opacity(0.20)
                    .brightness(-0.8)
            }
        }
    }
}

#Preview {
    GetStarted()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Gradient(colors: gradientColors))
        .foregroundStyle(.white)
}
