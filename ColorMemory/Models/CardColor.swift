//
//  CardColor.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import Foundation
import SwiftUI

/// The set of colours used to build the memory deck. Card faces are rendered
/// programmatically (gradient + SF Symbol) instead of shipping raster images —
/// this keeps the app asset-free, crisp at any size, and gives each colour a
/// distinct icon so pairs are distinguishable even without colour.
enum CardColor: String, CaseIterable, Identifiable {
    case ruby
    case amber
    case gold
    case emerald
    case teal
    case sky
    case violet
    case rose

    var id: String { rawValue }

    /// SF Symbol shown on the card face.
    var symbol: String {
        switch self {
        case .ruby: "heart.fill"
        case .amber: "flame.fill"
        case .gold: "star.fill"
        case .emerald: "leaf.fill"
        case .teal: "cloud.fill"
        case .sky: "drop.fill"
        case .violet: "moon.fill"
        case .rose: "sparkles"
        }
    }

    /// Two-stop palette used to build the face gradient.
    private var shades: [Color] {
        switch self {
        case .ruby: [Color(red: 0.98, green: 0.36, blue: 0.42), Color(red: 0.79, green: 0.11, blue: 0.24)]
        case .amber: [Color(red: 1.00, green: 0.62, blue: 0.30), Color(red: 0.90, green: 0.35, blue: 0.09)]
        case .gold: [Color(red: 1.00, green: 0.84, blue: 0.36), Color(red: 0.93, green: 0.62, blue: 0.12)]
        case .emerald: [Color(red: 0.36, green: 0.85, blue: 0.55), Color(red: 0.10, green: 0.60, blue: 0.36)]
        case .teal: [Color(red: 0.33, green: 0.83, blue: 0.83), Color(red: 0.08, green: 0.55, blue: 0.62)]
        case .sky: [Color(red: 0.42, green: 0.68, blue: 0.99), Color(red: 0.13, green: 0.40, blue: 0.85)]
        case .violet: [Color(red: 0.68, green: 0.52, blue: 0.98), Color(red: 0.42, green: 0.26, blue: 0.80)]
        case .rose: [Color(red: 0.99, green: 0.55, blue: 0.78), Color(red: 0.86, green: 0.22, blue: 0.55)]
        }
    }

    /// Gradient fill for the card face.
    var gradient: LinearGradient {
        LinearGradient(colors: shades, startPoint: .topLeading, endPoint: .bottomTrailing)
    }

    /// A single representative colour (used by the logo).
    var solid: Color { shades[0] }
}
