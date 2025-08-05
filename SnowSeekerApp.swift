//
//  SnowSeekerApp.swift
//  SnowSeeker
//
//  Created by hst on 04/08/2025.
//

import SwiftUI

@main
struct SnowSeekerApp: App {
    @StateObject private var favorites = Favorites()
    var body: some Scene {
        WindowGroup {
            ContentView()
            .environmentObject(favorites)
        }
    }
}
