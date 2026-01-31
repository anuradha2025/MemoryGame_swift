//
//  GameView.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI

struct GameView: View {
    @ObservedObject var profileVM: ProfileViewModel
    @State private var difficulty: Difficulty = .easy
    @State private var showDifficultySheet = false
    
    // Game State
    @State private var tiles: [Tile] = []
    @State private var score = 0
    @State private var firstSelectedIndex: Int? = nil
    @State private var isProcessing = false
    @State private var startTime: Date?
    @State private var showWinAlert = false
    @State private var timeTaken: Double = 0.0
    
    enum Difficulty: String {
        case easy = "Easy (3x3)"
        case medium = "Medium (5x5)"
        case hard = "Hard (7x7)"
        
        var gridSize: Int {
            switch self {
            case .easy: return 3
            case .medium: return 5
            case .hard: return 7
            }
        }
    }
    
    var body: some View {
        VStack {
            Text("Score: \(score)")
                .font(.title2).bold()
                .padding()
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: difficulty.gridSize), spacing: 8) {
                ForEach(tiles.indices, id: \.self) { index in
                    TileView(tile: tiles[index])
                        .onTapGesture {
                            handleTap(at: index)
                        }
                }
            }
            .padding()
            .animation(.easeInOut, value: tiles.count) // Smooth transition when grid changes
            
            Spacer()
            
            Button("Restart") {
                setupGame()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding()
        }
        .navigationTitle("Classic Mode")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showDifficultySheet = true
                } label: {
                    Image(systemName: "gearshape.fill")
                }
            }
        }
        // FIX: Changed from .actionSheet to .alert for a better, centered UI
        .alert("Select Difficulty", isPresented: $showDifficultySheet) {
            Button("Easy (3x3)") { difficulty = .easy; setupGame() }
            Button("Medium (5x5)") { difficulty = .medium; setupGame() }
            Button("Hard (7x7)") { difficulty = .hard; setupGame() }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Choose a grid size to start a new game.")
        }
        .onAppear {
            setupGame()
            profileVM.incrementGamesPlayed()
        }
        .alert("Congratulations!", isPresented: $showWinAlert) {
            Button("Restart") { setupGame() }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("You finished in \(String(format: "%.1f", timeTaken)) seconds!")
        }
    }
    
    func setupGame() {
        score = 0
        firstSelectedIndex = nil
        isProcessing = false
        startTime = Date()
        
        let count = difficulty.gridSize * difficulty.gridSize
        let pairs = count / 2
        
        var colors: [Color] = []
        let baseColors: [Color] = [.red, .blue, .green, .orange, .purple, .cyan, .mint, .indigo, .brown]
        
        for _ in 0..<pairs {
            let color = baseColors.randomElement() ?? .blue
            colors.append(color)
            colors.append(color)
        }
        
        if count % 2 != 0 {
            colors.append(Color(uiColor: .systemGray4))
        }
        
        colors.shuffle()
        tiles = colors.map { Tile(color: $0) }
    }
    
    func handleTap(at index: Int) {
        if isProcessing || tiles[index].isRevealed || tiles[index].isMatched { return }
        
        tiles[index].isRevealed = true
        
        if let first = firstSelectedIndex {
            isProcessing = true
            if tiles[first].color == tiles[index].color {
                tiles[first].isMatched = true
                tiles[index].isMatched = true
                score += 1
                firstSelectedIndex = nil
                isProcessing = false
                checkForWin()
            } else {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    tiles[first].isRevealed = false
                    tiles[index].isRevealed = false
                    firstSelectedIndex = nil
                    isProcessing = false
                }
            }
        } else {
            firstSelectedIndex = index
        }
    }
    
    func checkForWin() {
        let pairs = (difficulty.gridSize * difficulty.gridSize) / 2
        if score == pairs {
            timeTaken = Date().timeIntervalSince(startTime ?? Date())
            profileVM.incrementWins()
            saveBestTime(time: timeTaken)
            showWinAlert = true
        }
    }
    
    func saveBestTime(time: Double) {
        let key = "time_\(difficulty == .easy ? "easy" : difficulty == .medium ? "medium" : "hard")"
        let current = UserDefaults.standard.double(forKey: key)
        if current == 0 || time < current {
            UserDefaults.standard.set(time, forKey: key)
        }
    }
}
