//
//  HighScoreView.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import SwiftUI
import SwiftData

/// Displays stored high scores as a three-column table (Rank, Name, Score),
/// sorted by score descending. Replaces the original `HighScoreTVC`.
struct HighScoreView: View {
    @Query(sort: [SortDescriptor(\ScoreEntry.score, order: .reverse)])
    private var scores: [ScoreEntry]

    var body: some View {
        Group {
            if scores.isEmpty {
                ContentUnavailableView(
                    "No High Scores Yet",
                    systemImage: "trophy",
                    description: Text("Finish a game to record your first score.")
                )
            } else {
                List {
                    Section {
                        ForEach(Array(scores.enumerated()), id: \.element.id) { index, entry in
                            HStack {
                                Text("\(index + 1)")
                                    .frame(width: 44, alignment: .leading)
                                    .foregroundStyle(.secondary)
                                Text(entry.name)
                                Spacer()
                                Text("\(entry.score)")
                                    .monospacedDigit()
                                    .fontWeight(.semibold)
                            }
                        }
                    } header: {
                        HStack {
                            Text("Rank")
                                .frame(width: 44, alignment: .leading)
                            Text("Name")
                            Spacer()
                            Text("Score")
                        }
                    }
                }
            }
        }
        .navigationTitle("High Scores")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        HighScoreView()
    }
    .modelContainer(for: ScoreEntry.self, inMemory: true)
}
