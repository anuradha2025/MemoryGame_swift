//
//  ProfileView.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI
import PhotosUI

struct ProfileView: View {
    @ObservedObject var viewModel: ProfileViewModel
    @State private var isEditing = false
    @State private var tempName = ""
    @State private var selectedItem: PhotosPickerItem? = nil
    @State private var selectedImageData: Data? = nil
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Avatar Area
                VStack {
                    if let data = selectedImageData ?? viewModel.avatarData, let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.white, lineWidth: 4))
                            .shadow(radius: 5)
                    } else {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .foregroundColor(.gray)
                            .frame(width: 120, height: 120)
                    }
                    
                    if isEditing {
                        PhotosPicker(selection: $selectedItem, matching: .images, photoLibrary: .shared()) {
                            Label("Change Photo", systemImage: "camera.fill")
                                .font(.caption)
                                .padding(8)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .clipShape(Capsule())
                        }
                        .onChange(of: selectedItem) { newItem in
                            Task {
                                if let data = try? await newItem?.loadTransferable(type: Data.self) {
                                    selectedImageData = data
                                }
                            }
                        }
                    }
                }
                .padding(.top)
                
                // Name
                if isEditing {
                    TextField("Username", text: $tempName)
                        .font(.title2).bold()
                        .multilineTextAlignment(.center)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                } else {
                    Text(viewModel.username)
                        .font(.title).bold()
                    Text("Joined \(viewModel.joinedDate)")
                        .foregroundColor(.secondary)
                }
                
                // Stats Card
                HStack {
                    VStack {
                        Text("\(viewModel.gamesPlayed)")
                            .font(.title).bold().foregroundColor(.blue)
                        Text("Games Played").font(.caption)
                    }
                    .frame(maxWidth: .infinity)
                    
                    Divider()
                    
                    VStack {
                        Text("\(viewModel.wins)")
                            .font(.title).bold().foregroundColor(.blue)
                        Text("Total Wins").font(.caption)
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(radius: 2)
                .padding(.horizontal)
                
                Spacer()
                
                if isEditing {
                    HStack {
                        Button("Cancel") {
                            isEditing = false
                            selectedImageData = nil
                        }
                        .foregroundColor(.red)
                        
                        Spacer()
                        
                        Button("Save Changes") {
                            viewModel.saveProfile(name: tempName, image: selectedImageData ?? viewModel.avatarData)
                            isEditing = false
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                } else {
                    Button("Edit Profile") {
                        tempName = viewModel.username
                        isEditing = true
                    }
                    .buttonStyle(.bordered)
                }
            }
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("My Profile")
    }
}
