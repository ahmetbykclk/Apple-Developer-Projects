//
//  SampleData.swift
//  FriendsFavoriteMovies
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
    
    var friend: Friend {
        Friend.sampleData.first!
    }
    
    var movie: Movie {
        Movie.SampleData.first!
    }
    
    private init () {
        let schema = Schema ([
            Friend.self,
            Movie.self,
            CastAndCrewMember.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        
        do {
            modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
            insertSampleData()
            try context.save()
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }
    
    private func insertSampleData() {
        let alice = CastAndCrewMember(name: "Alice Smith")
        let bob = CastAndCrewMember(name: "Bob Johnson")
        let carol = CastAndCrewMember(name: "Carol Lee")
        let dave = CastAndCrewMember(name: "Dave Kim")
        let eve = CastAndCrewMember(name: "Eve Brown")
        let frank = CastAndCrewMember(name: "Frank White")
        
        let allMembers = [alice, bob, carol, dave, eve, frank]
        for member in allMembers {
            context.insert(member)
        }
        
        let movies = Movie.SampleData
        movies[0].castAndCrew = [alice, bob]
        movies[1].castAndCrew = [carol, dave]
        movies[2].castAndCrew = [eve, frank]
        movies[3].castAndCrew = [alice, carol]
        movies[4].castAndCrew = [bob, dave, eve]
        movies[5].castAndCrew = [frank]
        
        for friend in Friend.sampleData {
            context.insert(friend)
        }
        
        for movie in movies {
            context.insert(movie)
        }
        
        Friend.sampleData[0].favoriteMovie = movies[1]
        Friend.sampleData[2].favoriteMovie = movies[0]
        Friend.sampleData[3].favoriteMovie = movies[4]
        Friend.sampleData[4].favoriteMovie = movies[2]
    }
}
