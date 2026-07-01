//
//  Card.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import Foundation

/// A single card on the board. Analogous to `BoardCell` in Tic Tac Toe:
/// it holds its identity and the mutable presentation state. It is `@Observable`
/// so each `CardView` re-renders independently when its own flip/match state
/// changes, instead of relying on the parent view recomputing.
@Observable
class Card: Identifiable {
    let id = UUID()
    let color: CardColor
    var isFaceUp: Bool = false
    var isMatched: Bool = false

    init(color: CardColor) {
        self.color = color
    }
}
