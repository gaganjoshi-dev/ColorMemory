//
//  GameStatus.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import Foundation

enum GameStatus: String {
    case inProgress = "In Progress"
    case finished = "Game Over"
}

/// Describes what happened after a card was flipped, so the view layer can
/// drive the appropriate animation, pause and sound.
enum FlipOutcome {
    case ignored
    case firstCardFlipped
    case secondCardFlipped
}

/// The result of resolving a flipped pair after the mandatory pause.
enum MatchResult {
    case matched
    case mismatched
}
