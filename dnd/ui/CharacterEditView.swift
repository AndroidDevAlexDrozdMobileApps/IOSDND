//
//  CharacterEditView.swift
//  dnd
//
//  Created by Alex on 12.11.25.
//

import Foundation
import SwiftUI

struct CharacterEditView: View {
    @Environment(\.presentationMode) var presentation
    @State var name: String = ""
    @State var clazz: String = ""
    @State var level: Int = 1
    var onSave: (DnDCharacter) -> Void

    var body: some View {
        NavigationView {
            Form {
                TextField("Name", text: $name)
                TextField("Class", text: $clazz)
                Stepper("Level: \(level)", value: $level, in: 1...20)
            }
            .navigationTitle("New Character")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let c = DnDCharacter(name: name, race: nil, characterClass: clazz, level: level, hpMax: 10, hpCurrent: 10, stats: DnDCharacter.AbilityScore.defaultSet(), notes: nil)
                        onSave(c)
                        presentation.wrappedValue.dismiss()
                    }.disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { presentation.wrappedValue.dismiss() }
                }
            }
        }
    }
}
