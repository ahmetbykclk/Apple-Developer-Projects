//
//  FilteredMovieList.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmet Büyükçelik on 19.07.2025.
//

import SwiftUI

struct FilteredMovieList: View {
    @State private var searchText = ""
    @State private var sortByReleaseDate = false
    
    var body: some View {
        NavigationSplitView {
            VStack {
                Toggle("Sort by Release Date", isOn: $sortByReleaseDate)
                    .padding(.horizontal)
                
                MovieList(titleFilter: searchText, sortByReleaseDate: sortByReleaseDate)
                    .searchable(text: $searchText)
            }
        } detail: {
            Text("Select a movie")
                .navigationTitle("Movie")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    FilteredMovieList()
        .modelContainer(SampleData.shared.modelContainer)
}
