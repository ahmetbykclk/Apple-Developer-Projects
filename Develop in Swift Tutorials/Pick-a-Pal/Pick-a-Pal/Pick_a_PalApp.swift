//
//  Pick_a_PalApp.swift
//  Pick-a-Pal
//
//  Created by Ahmet Büyükçelik on 2.07.2025.
//

import SwiftUI
import SwiftData

@main
struct Pick_a_PalApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Pal.self)
    }
}
