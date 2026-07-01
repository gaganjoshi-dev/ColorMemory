//
//  ColorMemoryViewModel.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import Foundation
import SwiftUI

/// Orchestrates the game: it forwards taps to the `Game` model and owns all the
/// timing, animation and sound concerns. Mirrors `TicTacToeViewModel`, where the
/// view model handles the pause (there, the bot's "thinking" delay).
@Observable
class ColorMemoryViewModel {

    var game: Game
    /// While a flipped pair is being evaluated the board is locked, giving the
    /// player the required one second to see the second card before scoring.
    var isEvaluating = false
    /// Drives presentation of the name-entry prompt when the game finishes.
    var showNamePrompt = false

    private let evaluationDelay: TimeInterval = 1.0

    init(game: Game) {
        self.game = game
    }

    func resetGame() {
        game = Game(pairCount: game.pairCount)
        isEvaluating = false
        showNamePrompt = false
    }

    func choose(_ card: Card) {
        guard !isEvaluating, game.status == .inProgress else { return }

        let outcome = withAnimation { game.flip(card) }
        guard outcome != .ignored else { return }

        SoundPlayer.playFlip()

        if outcome == .secondCardFlipped {
            scheduleRoundResolution()
        }
    }

    /// Waits one second (spec requirement) so the player can see the second
    /// card, then scores the round and flips/removes the pair.
    private func scheduleRoundResolution() {
        isEvaluating = true
        DispatchQueue.main.asyncAfter(deadline: .now() + evaluationDelay) { [weak self] in
            guard let self else { return }

            let result = withAnimation { self.game.resolveRound() }
            switch result {
            case .matched:
                SoundPlayer.playMatch()
            case .mismatched:
                SoundPlayer.playMismatch()
            }

            self.isEvaluating = false

            if self.game.status == .finished {
                SoundPlayer.playFinished()
                self.showNamePrompt = true
            }
        }
    }
}
