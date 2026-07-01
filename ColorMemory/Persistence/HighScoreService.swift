//
//  HighScoreService.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import Foundation
import SwiftData

/// Encapsulates high-score persistence. Mirrors the behaviour of the original
/// `Scores + addScoreWithUserName:andScore:` helper: one record per user, and
/// an existing record is only updated when the new score is higher.
enum HighScoreService {

    static func addScore(name: String, score: Int, in context: ModelContext) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        let descriptor = FetchDescriptor<ScoreEntry>(
            predicate: #Predicate { $0.name == trimmed }
        )
        let existing = try? context.fetch(descriptor).first

        if let existing {
            if score > existing.score {
                existing.score = score
                existing.date = .now
            }
        } else {
            context.insert(ScoreEntry(name: trimmed, score: score))
        }

        try? context.save()
    }
}
