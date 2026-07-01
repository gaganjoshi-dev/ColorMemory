//
//  ColourMemoryLogo.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import SwiftUI

/// The app's wordmark, drawn in SwiftUI. Echoes the original playful multi-colour
/// "Colour Memory" logo but as crisp, asset-free vector text. Also offers a
/// compact `mark` used in the navigation bar.
struct ColourMemoryLogo: View {
    enum Style {
        case stacked
        case mark
    }

    var style: Style = .stacked
    var size: CGFloat = 40

    private let palette = CardColor.allCases.map(\.solid)

    var body: some View {
        switch style {
        case .stacked:
            VStack(spacing: -size * 0.12) {
                coloredWord("Colour")
                coloredWord("Memory")
            }
        case .mark:
            grid
        }
    }

    private func coloredWord(_ word: String) -> some View {
        HStack(spacing: 0) {
            ForEach(Array(word.enumerated()), id: \.offset) { index, character in
                Text(String(character))
                    .foregroundStyle(palette[index % palette.count])
            }
        }
        .font(.system(size: size, weight: .heavy, design: .rounded))
    }

    private var grid: some View {
        let dot = size * 0.42
        return LazyVGrid(
            columns: Array(repeating: GridItem(.fixed(dot), spacing: size * 0.14), count: 2),
            spacing: size * 0.14
        ) {
            ForEach(0..<4, id: \.self) { index in
                Circle()
                    .fill(palette[index])
                    .frame(width: dot, height: dot)
            }
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    VStack(spacing: 30) {
        ColourMemoryLogo(style: .stacked, size: 44)
        ColourMemoryLogo(style: .mark, size: 28)
    }
}
