//
//  CastAndCrewMemberDetail.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import SwiftUI
import SwiftData

struct CastAndCrewMemberDetail: View {
    @Bindable var member: CastAndCrewMember
    let isNew: Bool
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @Query(sort: \Movie.title) private var allMovies: [Movie]
    
    var moviesWithThisMember: [Movie] {
        allMovies.filter { movie in
            movie.castAndCrew.contains(where: { $0.persistentModelID == member.persistentModelID })
        }
    }
    
    var body: some View {
        Form {
            TextField("Name", text: $member.name)
                .autocorrectionDisabled()
            if !moviesWithThisMember.isEmpty {
                Section("Movies") {
                    ForEach(moviesWithThisMember, id: \.self) { movie in
                        Text(movie.title)
                    }
                }
            }
        }
        .navigationTitle(isNew ? "New Member" : "Cast & Crew Member")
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
                        context.delete(member)
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    let member = CastAndCrewMember(name: "Alice Smith")
    let movie = Movie(title: "Sample Movie", releaseDate: .now)
    member.movies = [movie]
    return NavigationStack {
        CastAndCrewMemberDetail(member: member, isNew: false)
    }
} 
