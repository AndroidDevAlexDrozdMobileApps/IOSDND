//
//  Dice.swift
//  dnd
//
//  Created by Alex on 12.11.25.
//

import Foundation

enum DiceError: Error {
    case invalidExpression
}

struct DiceRollResult: Identifiable {
    let id = UUID()
    let expression: String
    let total: Int
    let detail: String
    let rolls: [Int]
}

final class Dice {
    static func roll(n: Int, sides: Int) -> [Int] {
        precondition(n >= 0 && sides >= 1)
        var out: [Int] = []
        for _ in 0..<n {
            let r = Int.random(in: 1...sides)
            out.append(r)
        }
        return out
    }

    static func evaluate(expression: String, advantage: Bool = false, disadvantage: Bool = false) throws -> DiceRollResult {
        let expr = expression.replacingOccurrences(of: " ", with: "")
        if expr.isEmpty { throw DiceError.invalidExpression }

        var idx = expr.startIndex
        var terms: [(sign: Int, token: String)] = []
        var currentSign = 1
        var buffer = ""
        while idx < expr.endIndex {
            let ch = expr[idx]
            if ch == "+" || ch == "-" {
                if !buffer.isEmpty {
                    terms.append((sign: currentSign, token: buffer))
                    buffer = ""
                }
                currentSign = (ch == "+") ? 1 : -1
                idx = expr.index(after: idx)
            } else {
                buffer.append(ch)
                idx = expr.index(after: idx)
            }
        }
        if !buffer.isEmpty { terms.append((sign: currentSign, token: buffer)) }

        var total = 0
        var rollsAll: [Int] = []
        var detailParts: [String] = []

        for (sign, token) in terms {
            if let i = Int(token) {
                total += sign * i
                detailParts.append("\(sign == -1 ? "-" : "+")\(i)")
                continue
            }
            let lower = token.lowercased()
            if lower.contains("d") {
                let comps = lower.split(separator: "d", maxSplits: 1)
                if comps.count == 2 {
                    let numStr = String(comps[0])
                    let sidesStr = String(comps[1])
                    let n = numStr.isEmpty ? 1 : Int(numStr) ?? -1
                    guard n >= 0, let sides = Int(sidesStr), sides >= 1 else {
                        throw DiceError.invalidExpression
                    }
                    if (advantage || disadvantage) && sides == 20 && (token.lowercased().contains("d20")) {
                        let r1 = roll(n: 1, sides: 20).first!
                        let r2 = roll(n: 1, sides: 20).first!
                        let chosen = advantage ? max(r1, r2) : min(r1, r2)
                        total += sign * chosen
                        rollsAll.append(r1); rollsAll.append(r2)
                        detailParts.append("\(sign == -1 ? "-" : "+")d20[\(r1),\(r2)]→\(chosen)")
                    } else {
                        let r = roll(n: n, sides: sides)
                        let sum = r.reduce(0, +)
                        total += sign * sum
                        rollsAll.append(contentsOf: r)
                        detailParts.append("\(sign == -1 ? "-" : "+")\(n)d\(sides):\(r)")
                    }
                } else {
                    throw DiceError.invalidExpression
                }
            } else {
                throw DiceError.invalidExpression
            }
        }
                var detail = detailParts.joined(separator: " ")
                if detail.hasPrefix("+") { detail.removeFirst() }

                return DiceRollResult(expression: expression, total: total, detail: detail, rolls: rollsAll)
            }
        }
