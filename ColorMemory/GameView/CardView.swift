//
//  CardView.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import SwiftUI

/// A single flippable card, drawn entirely in SwiftUI (no image assets).
/// Shows a patterned back when face down, a gradient + icon face when flipped
/// up, and fades away once matched.
struct CardView: View {
    let card: Card

    private let cornerRadius: CGFloat = 14

    var body: some View {
        ZStack {
            if card.isFaceUp {
                cardFace
                    .transition(.scale(scale: 0.85).combined(with: .opacity))
            } else {
                cardBack
                    .transition(.opacity)
            }
        }
        .frame(maxWidth: .infinity)
        .aspectRatio(0.8, contentMode: .fit)
        .opacity(card.isMatched ? 0 : 1)
    }

    private var cardFace: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(card.color.gradient)
            .overlay {
                Image(systemName: card.color.symbol)
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.2), radius: 3, y: 2)
                    .padding(.horizontal, 22)
                    .padding(.vertical, 26)
            }
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .strokeBorder(.white.opacity(0.55), lineWidth: 1)
            }
            .shadow(color: .black.opacity(0.15), radius: 4, y: 3)
    }

    private var cardBack: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(
                LinearGradient(
                    colors: [Color(red: 0.20, green: 0.22, blue: 0.36),
                             Color(red: 0.11, green: 0.12, blue: 0.22)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .overlay {
                Image(systemName: "questionmark")
                    .resizable()
                    .scaledToFit()
                    .fontWeight(.bold)
                    .foregroundStyle(.white.opacity(0.16))
                    .padding(28)
            }
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .strokeBorder(.white.opacity(0.10), lineWidth: 1)
            }
            .shadow(color: .black.opacity(0.15), radius: 4, y: 3)
    }
}

#Preview {
    HStack {
        CardView(card: { let c = Card(color: .ruby); c.isFaceUp = true; return c }())
        CardView(card: Card(color: .sky))
    }
    .padding()
}
