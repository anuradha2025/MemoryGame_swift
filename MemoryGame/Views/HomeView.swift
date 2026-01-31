//
//  HomeView.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var profileVM = ProfileViewModel()
    
    // Grid layout for 2 columns
    let columns = [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)]
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Color(uiColor: .systemGroupedBackground).ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Hello, \(profileVM.username)!")
                                .foregroundColor(.secondary)
                                .fontWeight(.semibold)
                            Text("Ready to train?")
                                .font(.largeTitle)
                                .fontWeight(.black)
                        }
                        Spacer()
                        
                        NavigationLink(destination: ProfileView(viewModel: profileVM)) {
                            if let data = profileVM.avatarData, let uiImage = UIImage(data: data) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 50, height: 50)
                                    .clipShape(Circle())
                            } else {
                                Image(systemName: "person.crop.circle.fill")
                                    .resizable()
                                    .foregroundColor(.blue)
                                    .frame(width: 50, height: 50)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top)
                    
                    // Main Actions
                    HStack(spacing: 16) {
                        // Play Now Card
                        NavigationLink(destination: GameView(profileVM: profileVM)) {
                            VStack(alignment: .leading) {
                                Circle()
                                    .fill(.white.opacity(0.3))
                                    .frame(width: 50, height: 50)
                                    .overlay(Image(systemName: "play.fill").foregroundColor(.white))
                                Spacer()
                                Text("Play Now")
                                    .font(.title3).bold()
                                    .foregroundColor(.white)
                                Text("Classic Mode")
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            .padding()
                            .frame(height: 180)
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .cornerRadius(24)
                            .shadow(radius: 5)
                        }
                        
                        // Progressive Card
                        NavigationLink(destination: ProgressiveView(profileVM: profileVM)) {
                            VStack(alignment: .leading) {
                                Circle()
                                    .fill(.white.opacity(0.3))
                                    .frame(width: 50, height: 50)
                                    // FIX: Changed icon from rocket.fill to bolt.fill
                                    .overlay(Image(systemName: "bolt.fill").foregroundColor(.white))
                                Spacer()
                                Text("Progressive")
                                    .font(.title3).bold()
                                    .foregroundColor(.white)
                                Text("Level Up")
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            .padding()
                            .frame(height: 180)
                            .frame(maxWidth: .infinity)
                            .background(Color.pink)
                            .cornerRadius(24)
                            .shadow(radius: 5)
                        }
                    }
                    .padding(.horizontal)
                    
                    // Leaderboard Card
                    NavigationLink(destination: LeaderboardView()) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Leaderboard")
                                    .font(.title2).bold()
                                    .foregroundColor(.primary)
                                Text("Check global ranking")
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Image(systemName: "trophy.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.yellow)
                        }
                        .padding(24)
                        .background(Color.white)
                        .cornerRadius(24)
                        .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 80)
                }
            }
            
            // How to Play FAB
            NavigationLink(destination: TutorialView()) {
                HStack {
                    Text("How to Play")
                        .fontWeight(.bold)
                    Image(systemName: "questionmark.circle.fill")
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .clipShape(Capsule())
                .shadow(radius: 5)
                .padding()
            }
        }
        .onAppear {
            profileVM.loadProfile()
        }
        .navigationBarHidden(true)
    }
}
