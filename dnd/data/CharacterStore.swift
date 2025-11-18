//
//  CharacterStore.swift
//  dnd
//
//  Created by Alex on 12.11.25.
//

import Foundation

final class CharacterStore: ObservableObject {
    @Published private(set) var characters: [DnDCharacter] = []

    private let fileURL: URL

    init(filename: String = "characters.json") {
        let fm = FileManager.default
        let docs = fm.urls(for: .documentDirectory, in: .userDomainMask).first!
        fileURL = docs.appendingPathComponent(filename)
        load()
    }

    func load() {
        do {
            let data = try Data(contentsOf: fileURL)
            let decoded = try JSONDecoder().decode([DnDCharacter].self, from: data)
            DispatchQueue.main.async { self.characters = decoded }
        } catch {
            // if file missing, start empty
            print("Load error or no file: \(error.localizedDescription)")
            self.characters = []
        }
    }

    func save() {
        do {
            let data = try JSONEncoder().encode(characters)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("Save failed: \(error)")
        }
    }

    func add(_ c: DnDCharacter) {
        characters.append(c)
        save()
    }

    func update(_ c: DnDCharacter) {
        if let idx = characters.firstIndex(where: { $0.id == c.id }) {
            characters[idx] = c
            save()
        }
    }

    func delete(_ id: UUID) {
        characters.removeAll { $0.id == id }
        save()
    }

    func exportJSON() -> Data? {
        try? JSONEncoder().encode(characters)
    }

    func importJSON(_ data: Data) throws {
        let decoded = try JSONDecoder().decode([DnDCharacter].self, from: data)
        characters = decoded
        save()
    }
}
