//
//  ContentView.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Friends", systemImage: "person.and.person") {
                FriendList()
            }
            
            Tab("Movies", systemImage: "film.stack") {
                FilteredMovieList()
            }
            
            Tab("Cast & Crew", systemImage: "person.3") {
                CastAndCrewMemberList()
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(SampleData.shared.modelContainer)
}
