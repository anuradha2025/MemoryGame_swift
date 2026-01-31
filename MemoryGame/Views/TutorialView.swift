//
//  TutorialView.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI

struct TutorialView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 12) {
                    Image(systemName: "studentdesk")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    
                    Text("How to Play")
                        .font(.largeTitle)
                        .fontWeight(.black)
                    
                    Text("Follow these simple steps to master the game.")
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top)
                
                // Steps with Images
                VStack(spacing: 24) {
                    // Step 1
                    TutorialCard(
                        step: "1",
                        title: "Tap to Reveal",
                        desc: "Tap any grey tile on the board to reveal its hidden color.",
                        imageName: "tutorial_step1" // Name of image in Assets
                    )
                    
                    // Step 2
                    TutorialCard(
                        step: "2",
                        title: "Find a Match",
                        desc: "Tap a second tile. Try to remember the colors you have seen!",
                        imageName: "tutorial_step2"
                    )
                    
                    // Step 3
                    TutorialCard(
                        step: "3",
                        title: "It's a Match!",
                        desc: "If the colors are the same, they stay revealed and you score points.",
                        imageName: "tutorial_match"
                    )
                    
                    // Step 4
                    TutorialCard(
                        step: "4",
                        title: "Try Again",
                        desc: "If they don't match, they will flip back over. Keep trying!",
                        imageName: "tutorial_nomatch"
                    )
                }
                .padding(.horizontal)
                
                // Pro Tip Card
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundColor(.yellow)
                        .font(.title2)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Pro Tip")
                            .font(.headline)
                            .foregroundColor(.yellow)
                        Text("Focus on clearing the board as fast as possible to get on the leaderboard!")
                            .font(.subheadline)
                            .foregroundColor(.white)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(uiColor: .darkGray))
                .cornerRadius(16)
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Sub-View for the Image Card
struct TutorialCard: View {
    let step: String
    let title: String
    let desc: String
    let imageName: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header Text
            HStack {
                Text(step)
                    .font(.headline)
                    .bold()
                    .frame(width: 32, height: 32)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .clipShape(Circle())
                
                Text(title)
                    .font(.title3)
                    .bold()
                    .padding(.leading, 8)
                
                Spacer()
            }
            .padding()
            
            Text(desc)
                .foregroundColor(.secondary)
                .font(.subheadline)
                .padding(.horizontal)
                .padding(.bottom)
            
            // The Image
            // We use optional binding just in case the image is missing,
            // so the app doesn't crash or show empty space.
            if UIImage(named: imageName) != nil {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .frame(height: 250) // Fixed height to keep uniform look
                    .background(Color(uiColor: .systemGray6))
                    .clipped()
            } else {
                // Fallback if image isn't in Assets yet
                ZStack {
                    Color(uiColor: .systemGray5)
                        .frame(height: 200)
                    Text("Image not found: \(imageName)")
                        .foregroundColor(.gray)
                }
            }
        }
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
    }
}
