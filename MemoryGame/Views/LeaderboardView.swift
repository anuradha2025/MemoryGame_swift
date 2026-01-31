//
//  LeaderboardView.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI

struct LeaderboardView: View {
    @AppStorage("prog_highscore_level") var progLevel = 0
    @AppStorage("prog_highscore_tiles") var progTiles = 0
    @AppStorage("time_easy") var timeEasy = 0.0
    @AppStorage("time_medium") var timeMedium = 0.0
    @AppStorage("time_hard") var timeHard = 0.0
    
    var body: some View {
        List {
            Section(header: Text("Progressive Mode")) {
                HStack {
                    VStack(alignment: .leading) {
                        Text("Max Level Reached").font(.caption).foregroundColor(.secondary)
                        Text(progLevel > 0 ? "Level \(progLevel)" : "—").font(.title2).bold()
                    }
                    Spacer()
                    Image(systemName: "trophy.fill").foregroundColor(.yellow)
                }
                HStack {
                    Text("Total Tiles Cleared")
                    Spacer()
                    Text("\(progTiles)")
                }
            }
            
            Section(header: Text("Best Times (Classic)")) {
                scoreRow(title: "Easy", time: timeEasy, color: .green)
                scoreRow(title: "Medium", time: timeMedium, color: .orange)
                scoreRow(title: "Hard", time: timeHard, color: .red)
            }
            
            Section {
                Button("Reset All Scores", role: .destructive) {
                    resetScores()
                }
            }
        }
        .navigationTitle("Hall of Fame")
    }
    
    func scoreRow(title: String, time: Double, color: Color) -> some View {
        HStack {
            Text(title).bold().foregroundColor(color)
            Spacer()
            Text(time > 0 ? String(format: "%.1fs", time) : "—")
        }
    }
    
    func resetScores() {
        progLevel = 0
        progTiles = 0
        timeEasy = 0
        timeMedium = 0
        timeHard = 0
    }
}
