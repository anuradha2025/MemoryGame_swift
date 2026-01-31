//
//  ProgressiveView.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI

struct ProgressiveView: View {
    @StateObject private var vm = ProgressiveViewModel()
    @ObservedObject var profileVM: ProfileViewModel
    @State private var showResetAlert = false
    
    var gridColumns: [GridItem] {
        let cols = Int(ceil(sqrt(Double(vm.tileCount))))
        return Array(repeating: GridItem(.flexible(), spacing: 8), count: cols)
    }
    
    var body: some View {
        ZStack {
            VStack {
                // HUD
                HStack {
                    VStack {
                        Text("LEVEL").font(.caption).foregroundColor(.secondary)
                        Text("\(vm.level)").font(.title).bold().foregroundColor(.blue)
                    }
                    Spacer()
                    VStack {
                        Text("TILES").font(.caption).foregroundColor(.secondary)
                        Text("\(vm.tileCount)").font(.title).bold().foregroundColor(.blue)
                    }
                }
                .padding()
                .background(Color.white)
                
                ScrollView {
                    LazyVGrid(columns: gridColumns, spacing: 8) {
                        ForEach(vm.tiles.indices, id: \.self) { index in
                            TileView(tile: vm.tiles[index])
                                .onTapGesture {
                                    vm.handleTap(at: index)
                                }
                        }
                    }
                    .padding()
                }
                
                Button(role: .destructive) {
                    showResetAlert = true
                } label: {
                    Text("Start from Beginning")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding()
                }
            }
            .blur(radius: vm.showLevelUp ? 10 : 0)
            
            // Level Up Overlay
            if vm.showLevelUp {
                ZStack {
                    Color.green.opacity(0.9).ignoresSafeArea()
                    VStack(spacing: 20) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 100))
                            .foregroundColor(.white)
                        Text("Level \(vm.level)")
                            .font(.largeTitle).fontWeight(.black)
                            .foregroundColor(.white)
                        Text("Complete!")
                            .font(.title2)
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
                .transition(.opacity)
            }
        }
        .navigationTitle("Progressive")
        .alert("Start from Beginning?", isPresented: $showResetAlert) {
            Button("Start Over", role: .destructive) {
                vm.resetRun()
                profileVM.incrementGamesPlayed()
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("This will reset your current run to Level 1. Your High Score will remain safe.")
        }
        .onAppear {
            // Count start if level 1
            if vm.level == 1 { profileVM.incrementGamesPlayed() }
        }
    }
}
