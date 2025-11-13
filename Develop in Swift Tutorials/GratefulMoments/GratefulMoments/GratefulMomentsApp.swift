//
//  GratefulMomentsApp.swift
//  GratefulMoments
//
//  Created by Ahmet Büyükçelik on 18.10.2025.
//

import SwiftUI
import SwiftData

@main
struct GratefulMomentsApp: App {
    let dataContainer = DataContainer()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(dataContainer)
        }
        .modelContainer(dataContainer.modelContainer)
    }
}
