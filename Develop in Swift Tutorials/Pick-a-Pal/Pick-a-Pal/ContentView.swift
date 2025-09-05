//
//  ContentView.swift
//  Pick-a-Pal
//
//  Created by Ahmet Büyükçelik on 2.07.2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context
    
    @Query(sort: \Pal.name) private var pals: [Pal]
    @State private var nameToAdd = ""
    @State private var pickedName = ""
    @State private var shouldRemovePickedName = false
    @State private var savedNames: [String] = []
    
    var body: some View {
        VStack {
            VStack(spacing: 8) {
                Image(systemName: "person.3.sequence.fill")
                    .foregroundStyle(.tint)
                    .symbolRenderingMode(.hierarchical)
                Text("Pick-a-Pal")
            }
            .font(.title)
            .bold()
            
            Text(pickedName.isEmpty ? " " : pickedName)
                .font(.title2)
                .bold()
                .foregroundStyle(.tint)
            
            HStack {
                Button("Save List") {
                    savedNames = pals.map { $0.name }
                }
                .buttonStyle(.borderedProminent)
                .font(.title3)
                
                Spacer()
                
                Button("Load List") {
                    Task {
                        for pal in pals {
                            context.delete(pal)
                        }
                        try? context.save()
                        
                        for name in savedNames {
                            context.insert(Pal(name: name))
                        }
                        try? context.save()
                    }
                }
                .buttonStyle(.borderedProminent)
                .font(.title3)
            }
            
            List {
                ForEach(pals) { pal in
                    Text(pal.name)
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        context.delete(pals[index])
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            TextField("Add name", text: $nameToAdd)
                .autocorrectionDisabled()
                .onSubmit {
                    let trimmed = nameToAdd.trimmingCharacters(in: .whitespacesAndNewlines)
                    if !trimmed.isEmpty && !pals.contains(where: { $0.name == trimmed }) {
                        context.insert(Pal(name: trimmed))
                        try? context.save()
                        nameToAdd = ""
                    }
                }
            
            Divider()
            
            Toggle("Remove when picked", isOn: $shouldRemovePickedName)
            
            Button {
                if let randomPal = pals.randomElement() {
                    pickedName = randomPal.name
                    if shouldRemovePickedName {
                        context.delete(randomPal)
                        try? context.save()
                    }
                } else {
                    pickedName = ""
                }
            } label: {
                Text("Pick Random Name")
                    .padding(.vertical, 8)
                    .padding(.horizontal, 16)
            }
            .buttonStyle(.borderedProminent)
            .font(.title2)
        }
        .padding()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Pal.self, inMemory: true)
}
