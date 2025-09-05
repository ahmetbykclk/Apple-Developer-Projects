//
//  ContentView.swift
//  Birthdays
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Query(sort: \Friend.name) private var friends: [Friend]
    @Environment(\.modelContext) private var context
    
    @State private var newName = ""
    @State private var newDate = Date.now
    @State private var newNotes = ""
    @State private var showAddSheet = false
    @State private var selectedFriend: Friend? = nil
    
    var body: some View {
        NavigationStack {
            List(friends) { friend in
                Button {
                    selectedFriend = friend
                } label: {
                    VStack(alignment: .leading) {
                        HStack {
                            if friend.isBirthdayToday {
                                Image(systemName: "birthday.cake")
                            }
                            Text(friend.name)
                                .bold(friend.isBirthdayToday)
                            
                            Spacer()
                            
                            Text(friend.birthday, format: .dateTime.month(.wide).day().year())
                        }
                        if !friend.notes.isEmpty {
                            Text(friend.notes)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Birthdays")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showAddSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                FriendDetailView()
            }
            .sheet(item: $selectedFriend) { friend in
                FriendDetailView(friend: friend)
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(SampleData.shared.modelContainer)
}
