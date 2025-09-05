//
//  FriendDetailView.swift
//  Birthdays
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import SwiftUI
import SwiftData

struct FriendDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    var friend: Friend?
    var isNew: Bool { friend == nil }
    
    @State private var name: String
    @State private var birthday: Date
    @State private var notes: String
    @State private var gifts: [Gift]
    @State private var newGiftTitle: String = ""
    @State private var newGiftNotes: String = ""
    
    init(friend: Friend? = nil) {
        self.friend = friend
        _name = State(initialValue: friend?.name ?? "")
        _birthday = State(initialValue: friend?.birthday ?? Date.now)
        _notes = State(initialValue: friend?.notes ?? "")
        _gifts = State(initialValue: friend?.gifts ?? [])
    }
    
    var body: some View {
        Form {
            Section(header: Text(isNew ? "New Birthday" : "Friend Details")) {
                TextField("Name", text: $name)
                
                DatePicker("Birthday", selection: $birthday, in: Date.distantPast...Date.now, displayedComponents: .date)
                
                TextField("Notes", text: $notes)
            }
            
            Section(header: Text("Gift Ideas")) {
                if gifts.isEmpty {
                    Text("No gift ideas yet.").foregroundColor(.gray)
                } else {
                    ForEach(gifts.indices, id: \.self) { idx in
                        HStack {
                            Button(action: {
                                gifts[idx].isPurchased.toggle()
                            }) {
                                Image(systemName: gifts[idx].isPurchased ? "checkmark.square" : "square")
                            }
                            VStack(alignment: .leading) {
                                Text(gifts[idx].title).strikethrough(gifts[idx].isPurchased)
                                if !gifts[idx].notes.isEmpty {
                                    Text(gifts[idx].notes).font(.caption).foregroundColor(.gray)
                                }
                            }
                            Spacer()
                        }
                    }
                    .onDelete { indices in
                        gifts.remove(atOffsets: indices)
                    }
                }
                HStack {
                    TextField("Gift title", text: $newGiftTitle)
                    
                    TextField("Notes", text: $newGiftNotes)
                    
                    Button("Add") {
                        let gift = Gift(title: newGiftTitle, notes: newGiftNotes)
                        gifts.append(gift)
                        newGiftTitle = ""
                        newGiftNotes = ""
                    }.disabled(newGiftTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            
            Section {
                Button(isNew ? "Save" : "Update") {
                    if isNew {
                        let newFriend = Friend(name: name, birthday: birthday, notes: notes, gifts: gifts)
                        context.insert(newFriend)
                    } else if let friend = friend {
                        friend.name = name
                        friend.birthday = birthday
                        friend.notes = notes
                        friend.gifts = gifts
                    }
                    dismiss()
                }
                .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                
                if !isNew {
                    Button("Delete", role: .destructive) {
                        if let friend = friend {
                            context.delete(friend)
                        }
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    FriendDetailView()
        .modelContainer(SampleData.shared.modelContainer)
}
