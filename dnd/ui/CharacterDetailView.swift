//
//  CharacterDetailView.swift
//  dnd
//
//  Created by Alex on 12.11.25.
//

import Foundation
import SwiftUI

struct CharacterDetailView: View {
    @EnvironmentObject var store: CharacterStore
    @State var character: DnDCharacter
    @State private var editingHP = false
    @State private var hpDelta: Int = 0
    @State private var showingDice = false

    var body: some View {
        Form {
            Section(header: Text("Info")) {
                Text(character.name).font(.title)
                Text("\(character.characterClass ?? "—") • lvl \(character.level)")
            }
            Section(header: Text("HP")) {
                HStack {
                    Text("\(character.hpCurrent)/\(character.hpMax)")
                    Spacer()
                    Button("Modify") { editingHP = true }
                }
            }
            Section(header: Text("Stats")) {
                ForEach(character.stats.indices, id: \.self) { index in
                    let s = character.stats[index]
                    HStack {
                        Text(s.name.toString())
                        Spacer()
                        Text("\(s.value)")
                        Button("-"){
                            character.stats[index].value -= 1
                            store.update(character)
                        }
                        .buttonStyle(.bordered)
                        Button("+"){
                            character.stats[index].value += 1
                            store.update(character)
                        }
                        .buttonStyle(.bordered)
                    }
                }
            }
            Section {
                Button("Open Dice Roller") { showingDice = true }
            }
        }
        .navigationTitle(character.name)
        .sheet(isPresented: $editingHP) {
            NavigationView {
                Form {
                    Stepper("Change HP by: \(hpDelta)", value: $hpDelta, in: -999...999)
                }
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Apply") {
                            var updated = character
                            updated.hpCurrent = max(0, min(updated.hpMax, updated.hpCurrent + hpDelta))
                            store.update(updated)
                            character = updated
                            editingHP = false
                        }
                    }
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { editingHP = false }
                    }
                }
            }
        }
        .sheet(isPresented: $showingDice) {
            DiceRollerView()
        }
    }
}
