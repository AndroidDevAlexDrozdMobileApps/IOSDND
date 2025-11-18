//
//  DndCharacter.swift
//  dnd
//
//  Created by Alex on 12.11.25.
//

import Foundation

enum Attr: String, Codable, CaseIterable{
    case STR
    case DEX
    case CON
    case INT
    case WIS
    case CHA
    
    func toString() -> String {
        return self.rawValue
    }
}

struct DnDCharacter: Codable, Identifiable {
    var id: UUID = UUID()
    var name: String
    var race: String?
    var characterClass: String?
    var level: Int = 1
    var hpMax: Int = 10
    var hpCurrent: Int = 10
    var stats: [AbilityScore] = AbilityScore.defaultSet()
    var notes: String?

    struct AbilityScore: Codable {
        var name: Attr
        var value: Int
        static func defaultSet() -> [AbilityScore] {
            return [
                AbilityScore(name: .STR, value: 10),
                AbilityScore(name: .DEX, value: 10),
                AbilityScore(name: .CON, value: 10),
                AbilityScore(name: .INT, value: 10),
                AbilityScore(name: .WIS, value: 10),
                AbilityScore(name: .CHA, value: 10)
            ]
        }
    }
}
