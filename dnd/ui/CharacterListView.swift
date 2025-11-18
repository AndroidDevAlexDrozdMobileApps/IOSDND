//
//  CharacterListView.swift
//  dnd
//
//  Created by Alex on 12.11.25.
//

import Foundation
import SwiftUI

struct CharacterListView: View {
    @EnvironmentObject var store: CharacterStore
    @State private var showingAdd = false

    var body: some View {
        List {
            ForEach(store.characters) { c in
                NavigationLink(destination: CharacterDetailView(character: c)) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(c.name).font(.headline)
                            Text("\(c.characterClass ?? "—") • lvl \(c.level)").font(.subheadline)
                        }
                        Spacer()
                        Text("\(c.hpCurrent)/\(c.hpMax)").font(.caption)
                    }
                }
            }
            .onDelete(perform: delete)
        }
        .scrollContentBackground(.hidden)
        .navigationTitle("Characters")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingAdd.toggle() }) {
                    Image(systemName: "plus")
                }
                .accessibilityLabel("Add character")
            }
        }
        .sheet(isPresented: $showingAdd) {
            CharacterEditView { newChar in
                store.add(newChar)
                showingAdd = false
            }
        }
    }

    func delete(at offsets: IndexSet) {
        for idx in offsets {
            let id = store.characters[idx].id
            store.delete(id)
        }
    }
}
