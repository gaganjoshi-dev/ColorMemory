//
//  StartTheGame.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import SwiftUI
import SwiftData

/// Landing screen: shows the logo, lets the player start a new game or jump to
/// the high scores table. Mirrors `StartTheGame` from the Tic Tac Toe app.
struct StartTheGame: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 40) {
                Spacer()

                ColourMemoryLogo(style: .stacked, size: 52)

                Text("Flip two cards each round to find matching colour pairs. Match for +2, miss for -1.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)

                Spacer()

                VStack(spacing: 16) {
                    NavigationLink {
                        ColorMemoryView()
                    } label: {
                        Text("Start Game")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    NavigationLink {
                        HighScoreView()
                    } label: {
                        Text("High Scores")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor.opacity(0.15))
                            .foregroundStyle(Color.accentColor)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 24)
            }
        }
    }
}

#Preview {
    StartTheGame()
        .modelContainer(for: ScoreEntry.self, inMemory: true)
}
