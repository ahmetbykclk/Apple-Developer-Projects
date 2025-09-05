//
//  MovieDetail.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import SwiftUI
import SwiftData

struct MovieDetail: View {
    @Bindable var movie: Movie
    let isNew: Bool
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @Query(sort: \CastAndCrewMember.name) private var allMembers: [CastAndCrewMember]
    @State private var selectedMemberIDs: Set<PersistentIdentifier> = []
    
    init(movie: Movie, isNew: Bool = false) {
        self.movie = movie
        self.isNew = isNew
    }
    
    var sortedFriends: [Friend] {
        movie.favoritedBy.sorted { first, second in
            first.name < second.name
        }
    }
    
    var body: some View {
        Form {
            TextField("Movie title", text: $movie.title)
            
            DatePicker("Release Date", selection: $movie.releaseDate, displayedComponents: .date)
            
            Section("Add Cast & Crew") {
                ForEach(allMembers, id: \.persistentModelID) { member in
                    Toggle(isOn: Binding(
                        get: { movie.castAndCrew.contains(where: { $0.persistentModelID == member.persistentModelID }) },
                        set: { isSelected in
                            if isSelected {
                                if !movie.castAndCrew.contains(where: { $0.persistentModelID == member.persistentModelID }) {
                                    movie.castAndCrew.append(member)
                                }
                            } else {
                                movie.castAndCrew.removeAll { $0.persistentModelID == member.persistentModelID }
                            }
                        }
                    )) {
                        Text(member.name)
                    }
                }
            }
            if !movie.favoritedBy.isEmpty {
                Section("Favorited By") {
                    ForEach(sortedFriends) { friend in
                        Text(friend.name)
                    }
                    .onDelete(perform: deleteFriend)
                }
            }
            if !movie.castAndCrew.isEmpty {
                Section("Cast & Crew") {
                    ForEach(movie.castAndCrew, id: \.self) { member in
                        Text(member.name)
                    }
                }
            }
            
        }
        .navigationTitle(isNew ? "New Movie" : "Movie")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if isNew {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        context.delete(movie)
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func deleteFriend(at offsets: IndexSet) {
        let friendsToRemove = offsets.map { sortedFriends[$0] }
        for friend in friendsToRemove {
            friend.favoriteMovie = nil
        }
    }
}

#Preview {
    NavigationStack {
        MovieDetail(movie: SampleData.shared.movie)
    }
}

#Preview("New Movie") {
    NavigationStack {
        MovieDetail(movie: SampleData.shared.movie, isNew: true)
    }
}
