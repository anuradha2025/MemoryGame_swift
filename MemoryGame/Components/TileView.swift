//
//  TileView.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI

struct TileView: View {
    let tile: Tile
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                if tile.isRevealed || tile.isMatched {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(tile.color)
                        .opacity(tile.isMatched ? 0.6 : 1.0)
                        
                    if tile.isMatched {
                        Image(systemName: "checkmark")
                            .foregroundColor(.white)
                            .font(.largeTitle)
                    }
                    if tile.isRevealed && tile.isOddOne {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                            .font(.largeTitle)
                    }
                } else {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(uiColor: .systemGray4))
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}
