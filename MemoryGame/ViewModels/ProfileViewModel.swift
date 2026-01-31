//
//  ProfileViewModel.swift
//  MemoryGame
//
//  Created by COBSCCOMP242P-020 on 2026-01-31.
//

import SwiftUI
import PhotosUI
import Combine

class ProfileViewModel: ObservableObject {
    @Published var username: String = "Loading..."
    @Published var avatarData: Data? = nil
    @Published var joinedDate: String = ""
    @Published var gamesPlayed: Int = 0
    @Published var wins: Int = 0
    
    init() {
        loadProfile()
    }
    
    func loadProfile() {
        // Load or Create Default
        if let savedName = UserDefaults.standard.string(forKey: "username") {
            self.username = savedName
            self.avatarData = UserDefaults.standard.data(forKey: "avatarData")
            self.joinedDate = UserDefaults.standard.string(forKey: "joinedDate") ?? ""
            self.gamesPlayed = UserDefaults.standard.integer(forKey: "gamesPlayed")
            self.wins = UserDefaults.standard.integer(forKey: "wins")
        } else {
            // Generate Random Default
            let randomId = Int.random(in: 1000...9999)
            let newName = "Player_\(randomId)"
            let date = Date().formatted(.dateTime.month().year())
            
            self.username = newName
            self.joinedDate = date
            self.saveProfile(name: newName, image: nil)
        }
    }
    
    func saveProfile(name: String, image: Data?) {
        self.username = name
        self.avatarData = image
        
        UserDefaults.standard.set(name, forKey: "username")
        UserDefaults.standard.set(image, forKey: "avatarData")
        UserDefaults.standard.set(self.joinedDate, forKey: "joinedDate")
    }
    
    func incrementGamesPlayed() {
        self.gamesPlayed += 1
        UserDefaults.standard.set(self.gamesPlayed, forKey: "gamesPlayed")
    }
    
    func incrementWins() {
        self.wins += 1
        UserDefaults.standard.set(self.wins, forKey: "wins")
    }
}
