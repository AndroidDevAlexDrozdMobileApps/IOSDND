//
//  dndApp.swift
//  dnd
//
//  Created by Alex on 12.11.25.
//

import SwiftUI

@main
struct dndApp: App {
    @StateObject private var store = CharacterStore()

    var body: some Scene {
        WindowGroup {
            NavigationView{
                CharacterListView()
                    .background(
                        Image("AppBackground")
                            .resizable()
                            .scaledToFill()
                            .ignoresSafeArea()
                    )
            }.environmentObject(store)
        }
    }
}
