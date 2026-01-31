//
//  ProgressiveViewModel.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI
import Combine

class ProgressiveViewModel: ObservableObject {
    @Published var level: Int = 1
    @Published var tileCount: Int = 9
    @Published var tiles: [Tile] = []
    @Published var score: Int = 0
    @Published var showLevelUp: Bool = false
    
    // Game Logic
    private var firstSelectedIndex: Int? = nil
    private var isProcessing: Bool = false
    
    init() {
        resumeGame()
    }
    
    func resumeGame() {
        let savedLevel = UserDefaults.standard.integer(forKey: "prog_current_level")
        let savedTiles = UserDefaults.standard.integer(forKey: "prog_current_tiles")
        
        if savedLevel > 0 {
            // If saved level is 1 (reset state), start at 1. Otherwise resume next level.
            if savedLevel == 1 && savedTiles == 9 {
                startLevel(level: 1, count: 9)
            } else {
                startLevel(level: savedLevel + 1, count: savedTiles + 1)
            }
        } else {
            startLevel(level: 1, count: 9)
        }
    }
    
    func startLevel(level: Int, count: Int) {
        self.level = level
        self.tileCount = count
        self.score = 0
        self.firstSelectedIndex = nil
        self.isProcessing = false
        self.showLevelUp = false
        
        // Generate Tiles
        let pairCount = count / 2
        let oddOneOut = count % 2 != 0
        
        var colors: [Color] = []
        for _ in 0..<pairCount {
            let color = Color(
                red: .random(in: 0...1),
                green: .random(in: 0...1),
                blue: .random(in: 0...1)
            )
            colors.append(color)
            colors.append(color)
        }
        
        if oddOneOut {
            colors.append(Color(uiColor: .systemGray4)) // Dud color
        }
        
        colors.shuffle()
        
        self.tiles = colors.map {
            Tile(color: $0, isOddOne: ($0 == Color(uiColor: .systemGray4) && oddOneOut))
        }
    }
    
    func handleTap(at index: Int) {
        if isProcessing || tiles[index].isRevealed || tiles[index].isMatched { return }
        
        // Reveal
        tiles[index].isRevealed = true
        
        // Check for Odd One
        if tiles[index].isOddOne {
            if let firstIndex = firstSelectedIndex {
                isProcessing = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                    self.tiles[firstIndex].isRevealed = false
                    self.tiles[index].isRevealed = false
                    self.firstSelectedIndex = nil
                    self.isProcessing = false
                }
            }
            return
        }
        
        if let firstIndex = firstSelectedIndex {
            // Check Match
            isProcessing = true
            if tiles[firstIndex].color == tiles[index].color {
                // Match!
                tiles[firstIndex].isMatched = true
                tiles[index].isMatched = true
                score += 1
                firstSelectedIndex = nil
                isProcessing = false
                
                let totalPairs = tileCount / 2
                if score == totalPairs {
                    levelComplete()
                }
            } else {
                // No Match
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    self.tiles[firstIndex].isRevealed = false
                    self.tiles[index].isRevealed = false
                    self.firstSelectedIndex = nil
                    self.isProcessing = false
                }
            }
        } else {
            firstSelectedIndex = index
        }
    }
    
    func levelComplete() {
        withAnimation { showLevelUp = true }
        saveProgress(level: level, tiles: tileCount)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            self.startLevel(level: self.level + 1, count: self.tileCount + 1)
        }
    }
    
    func saveProgress(level: Int, tiles: Int) {
        // Save Current Run
        UserDefaults.standard.set(level, forKey: "prog_current_level")
        UserDefaults.standard.set(tiles, forKey: "prog_current_tiles")
        
        // Save High Score
        let highLevel = UserDefaults.standard.integer(forKey: "prog_highscore_level")
        if level > highLevel {
            UserDefaults.standard.set(level, forKey: "prog_highscore_level")
            UserDefaults.standard.set(tiles, forKey: "prog_highscore_tiles")
        }
    }
    
    func resetRun() {
        UserDefaults.standard.set(1, forKey: "prog_current_level")
        UserDefaults.standard.set(9, forKey: "prog_current_tiles")
        startLevel(level: 1, count: 9)
    }
}
