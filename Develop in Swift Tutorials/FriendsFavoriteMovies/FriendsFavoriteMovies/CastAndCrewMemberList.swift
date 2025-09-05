//
//  CastAndCrewMemberList.swift
//  FriendsFavoriteMovies
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import SwiftUI
import SwiftData

struct CastAndCrewMemberList: View {
    @Query(sort: \CastAndCrewMember.name) private var members: [CastAndCrewMember]
    @Environment(\.modelContext) private var context
    @State private var newMember: CastAndCrewMember?
    @State private var searchText = ""
    
    var filteredMembers: [CastAndCrewMember] {
        if searchText.isEmpty {
            return members
        }
        let filtered = members.filter { member in
            member.name.localizedCaseInsensitiveContains(searchText)
        }
        return filtered
    }
    
    var body: some View {
        NavigationSplitView {
            membersListView
        } detail: {
            Text("Select a member")
                .navigationTitle("Cast & Crew")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    @ViewBuilder
    private var membersListView: some View {
        let membersToShow = filteredMembers
        Group {
            if !membersToShow.isEmpty {
                List {
                    ForEach(membersToShow) { member in
                        memberNavigationLink(for: member)
                    }
                    .onDelete(perform: deleteMembers(indexes:))
                }
            } else {
                ContentUnavailableView("Add Cast & Crew", systemImage: "person.3")
            }
        }
        .navigationTitle("Cast & Crew")
        .searchable(text: $searchText)
        .toolbar {
            ToolbarItem {
                Button("Add Member", systemImage: "plus", action: addMember)
            }
            ToolbarItem(placement: .topBarTrailing) {
                EditButton()
            }
        }
        .sheet(item: $newMember) { member in
            NavigationStack {
                CastAndCrewMemberDetail(member: member, isNew: true)
            }
            .interactiveDismissDisabled()
        }
    }
    
    @ViewBuilder
    private func memberNavigationLink(for member: CastAndCrewMember) -> some View {
        NavigationLink(member.name) {
            CastAndCrewMemberDetail(member: member, isNew: false)
        }
    }
    
    private func addMember() {
        let newMember = CastAndCrewMember(name: "")
        context.insert(newMember)
        self.newMember = newMember
    }
    
    private func deleteMembers(indexes: IndexSet){
        for index in indexes {
            context.delete(members[index])
        }
    }
}

#Preview {
    CastAndCrewMemberList()
        .modelContainer(SampleData.shared.modelContainer)
} 
