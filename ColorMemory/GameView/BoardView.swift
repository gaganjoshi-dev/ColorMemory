//
//  BoardView.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import SwiftUI

/// The 4-column grid of cards. Extracted into its own view so it owns its
/// invalidation scope and states its dependencies explicitly, rather than being
/// inlined into `ColorMemoryView.body`.
struct BoardView: View {
    let cards: [Card]
    let isEvaluating: Bool
    let onSelect: (Card) -> Void

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 4)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 10) {
            ForEach(cards) { card in
                CardView(card: card)
                    .onTapGesture {
                        onSelect(card)
                    }
            }
        }
        .disabled(isEvaluating)
    }
}
