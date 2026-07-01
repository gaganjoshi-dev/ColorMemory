//
//  ScoreEntry.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import Foundation
import SwiftData

/// Persisted high-score record. The SwiftData replacement for the original
/// Core Data `Scores` entity (`userName` / `userScore`).
@Model
final class ScoreEntry {
    var name: String
    var score: Int
    var date: Date

    init(name: String, score: Int, date: Date = .now) {
        self.name = name
        self.score = score
        self.date = date
    }
}
