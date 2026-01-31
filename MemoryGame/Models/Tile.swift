//
//  Tile.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI

struct Tile: Identifiable, Equatable {
    let id = UUID()
    let color: Color
    var isRevealed: Bool = false
    var isMatched: Bool = false
    var isOddOne: Bool = false
}
