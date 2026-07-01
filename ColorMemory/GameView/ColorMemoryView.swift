//
//  ColorMemoryView.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import SwiftUI
import SwiftData

struct ColorMemoryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var viewModel = ColorMemoryViewModel(game: Game())
    @State private var playerName: String = ""
    @State private var showEmptyNameAlert = false
    @State private var showHighScores = false

    var body: some View {
        VStack(spacing: 16) {
            BoardView(
                cards: viewModel.game.cards,
                isEvaluating: viewModel.isEvaluating,
                onSelect: viewModel.choose
            )
            Spacer(minLength: 0)
        }
        .padding()
        .navigationTitle("Score: \(viewModel.game.score)")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    ColourMemoryLogo(style: .mark, size: 24)
                }
                .accessibilityLabel("Back")
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("High Scores") {
                    showHighScores = true
                }
            }
        }
        .sheet(isPresented: $showHighScores) {
            NavigationStack {
                HighScoreView()
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Done") { showHighScores = false }
                        }
                    }
            }
        }
        .alert("Congrats!", isPresented: $viewModel.showNamePrompt) {
            TextField("Enter your name", text: $playerName)
            Button("Submit", action: submitScore)
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Your score is \(viewModel.game.score). Enter your name to save it.")
        }
        .alert("Invalid name", isPresented: $showEmptyNameAlert) {
            Button("OK") { viewModel.showNamePrompt = true }
        } message: {
            Text("Please enter a valid name to continue.")
        }
        .onDisappear {
            viewModel.resetGame()
        }
    }

    private func submitScore() {
        let trimmed = playerName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            showEmptyNameAlert = true
            return
        }
        HighScoreService.addScore(name: trimmed, score: viewModel.game.score, in: modelContext)
        playerName = ""
        viewModel.resetGame()
        // Notify the player of the current rankings after saving their score.
        showHighScores = true
    }
}


#Preview {
    NavigationStack {
        ColorMemoryView()
    }
    .modelContainer(for: ScoreEntry.self, inMemory: true)
}
