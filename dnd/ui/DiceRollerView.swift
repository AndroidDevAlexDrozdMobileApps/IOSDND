//
//  DiceRollerView.swift
//  dnd
//
//  Created by Alex on 12.11.25.
//

import Foundation
import SwiftUI

struct DiceRollerView: View {
    @State private var expression: String = "1d20+3"
    @State private var result: DiceRollResult?
    @State private var showError = false
    @State private var advantage = false
    @State private var disadvantage = false

    var body: some View {
        NavigationView {
            Form {
                TextField("Expression", text: $expression)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                Toggle("Advantage", isOn: $advantage)
                Toggle("Disadvantage", isOn: $disadvantage)
                Button("Roll") {
                    do {
                        // If both toggles accidentally on, ignore both
                        let adv = advantage && !disadvantage
                        let dis = disadvantage && !advantage
                        result = try Dice.evaluate(expression: expression, advantage: adv, disadvantage: dis)
                    } catch {
                        showError = true
                    }
                }
                if let r = result {
                    Section("Result") {
                        Text("Total: \(r.total)").font(.title2)
                        Text(r.detail).font(.caption).lineLimit(nil)
                    }
                }
            }
            .navigationTitle("Dice Roller")
            .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Done") { UIApplication.shared.inputViewController?.dismissKeyboard() } } }
            .alert(isPresented: $showError) { Alert(title: Text("Invalid expression"), message: Text("Use format like 2d6+3 or 1d20+5"), dismissButton: .default(Text("OK"))) }
        }
    }
}
