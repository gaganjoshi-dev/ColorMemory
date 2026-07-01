//
//  Game.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import Foundation

/// Core game logic for Colour Memory. Mirrors the role of `Game` in Tic Tac Toe:
/// it owns the board (cards), the score and the status, and exposes intent-based
/// methods. All timing/animation/sound concerns live in the view model.
///
/// Rules (from the original spec):
/// - 4x4 grid built from 8 colour pairs (16 cards), all face down.
/// - A round flips two cards. A match scores +2 and the pair is removed.
/// - A mismatch scores -1 and both cards are turned back down.
/// - The game finishes once all pairs are matched.
@Observable
class Game {

    private(set) var cards: [Card]
    private(set) var score: Int = 0
    private(set) var status: GameStatus = .inProgress

    /// Index of the first card of the current round, if one is flipped.
    private var firstFlippedIndex: Int?
    /// Index of the second card, held until the pair is resolved.
    private var secondFlippedIndex: Int?

    let pairCount: Int

    init(pairCount: Int = 8) {
        self.pairCount = pairCount
        self.cards = Game.buildDeck(pairCount: pairCount)
    }

    /// Builds a shuffled deck of `pairCount` colour pairs.
    private static func buildDeck(pairCount: Int) -> [Card] {
        let colors = Array(CardColor.allCases.prefix(pairCount))
        var deck = [Card]()
        for color in colors {
            deck.append(Card(color: color))
            deck.append(Card(color: color))
        }
        return deck.shuffled()
    }

    /// Flips the chosen card face up. Returns whether this was the first or
    /// second card of the round so the view model can decide what to do next.
    func flip(_ card: Card) -> FlipOutcome {
        guard status == .inProgress,
              secondFlippedIndex == nil,
              let index = cards.firstIndex(where: { $0.id == card.id }),
              !cards[index].isFaceUp,
              !cards[index].isMatched else {
            return .ignored
        }

        cards[index].isFaceUp = true

        if firstFlippedIndex == nil {
            firstFlippedIndex = index
            return .firstCardFlipped
        } else {
            secondFlippedIndex = index
            return .secondCardFlipped
        }
    }

    /// Resolves the two flipped cards after the mandatory one second pause,
    /// updating the score and either matching or flipping the pair back down.
    @discardableResult
    func resolveRound() -> MatchResult {
        guard let first = firstFlippedIndex,
              let second = secondFlippedIndex else {
            return .mismatched
        }

        let result: MatchResult
        if cards[first].color == cards[second].color {
            cards[first].isMatched = true
            cards[second].isMatched = true
            score += 2
            result = .matched
        } else {
            cards[first].isFaceUp = false
            cards[second].isFaceUp = false
            score -= 1
            result = .mismatched
        }

        firstFlippedIndex = nil
        secondFlippedIndex = nil
        updateStatus()
        return result
    }

    private func updateStatus() {
        if cards.allSatisfy({ $0.isMatched }) {
            status = .finished
        }
    }
}
