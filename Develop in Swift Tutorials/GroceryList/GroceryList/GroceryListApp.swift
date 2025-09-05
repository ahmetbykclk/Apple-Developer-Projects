//
//  GroceryListApp.swift
//  GroceryList
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import SwiftUI
import SwiftData

@main
struct GroceryListApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Grocery.self)
        }
    }
}
