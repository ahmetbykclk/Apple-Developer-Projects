//
//  SampleData.swift
//  Birthdays
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import Foundation
import SwiftData

@MainActor
class SampleData {
    static let shared = SampleData()

    let modelContainer: ModelContainer

    var context: ModelContext {
        modelContainer.mainContext
    }

    private init() {
        let schema = Schema([Friend.self, Gift.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)

        do {
            modelContainer = try ModelContainer(for: schema, configurations: [config])
            insertSampleData()
            try context.save()
        } catch {
            fatalError("SampleData ModelContainer Error: \(error.localizedDescription)")
        }
    }

    private func insertSampleData() {
        for friend in Friend.sampleData {
            context.insert(friend)
        }
    }
}
