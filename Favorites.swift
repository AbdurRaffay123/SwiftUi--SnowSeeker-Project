//
//  Favorites.swift
//  SnowSeeker
//
//  Created by hst on 05/08/2025.
//

import SwiftUI


final class Favorites: ObservableObject {
    @Published private(set) var resorts: Set<String>
    private let key = "favorites"

    init() {
        resorts = []
        // Load from UserDefaults if you want
    }

    func add(_ resort: Resort) {
        resorts.insert(resort.id)
        save()
    }

    func remove(_ resort: Resort) {
        resorts.remove(resort.id)
        save()
    }

    func contain(_ resort: Resort) -> Bool {
        return resorts.contains(resort.id)
    }

    private func save() {
        // Optional: implement UserDefaults saving here
    }
}
