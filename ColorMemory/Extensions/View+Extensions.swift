//
//  View+Extensions.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import Foundation
import SwiftUI

extension View {
    func centerHorizontally() -> some View {
        HStack {
            Spacer()
            self
            Spacer()
        }
    }
}
