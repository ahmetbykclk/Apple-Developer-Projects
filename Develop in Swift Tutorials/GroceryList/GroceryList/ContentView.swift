//
//  ContentView.swift
//  GroceryList
//
//  Created by Ahmet Büyükçelik on 10.07.2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Query(sort: \Grocery.name) private var groceries: [Grocery]
    @Environment(\.modelContext) private var context
    
    @State private var newItemName = ""
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(groceries) { grocery in
                    HStack {
                        Button {
                            grocery.isChecked.toggle()
                        } label: {
                            Image(systemName: grocery.isChecked ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(grocery.isChecked ? .green : .gray)
                        }
                        
                        Text(grocery.name)
                            .strikethrough(grocery.isChecked)
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .navigationTitle("Grocery List")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Reset") {
                        for item in groceries {
                            item.isChecked = false
                        }
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                VStack(spacing: 10) {
                    Text("Add Grocery Item").bold()
                    HStack {
                        TextField("E.g. Milk", text: $newItemName)
                            .textFieldStyle(.roundedBorder)
                        
                        Button("Add") {
                            let newItem = Grocery(name: newItemName)
                            context.insert(newItem)
                            newItemName = ""
                        }
                        .disabled(newItemName.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                }
                .padding()
                .background(.bar)
            }
        }
    }
    
    private func deleteItems(at offsets: IndexSet) {
        for index in offsets {
            context.delete(groceries[index])
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Grocery.self, inMemory: true)
}
