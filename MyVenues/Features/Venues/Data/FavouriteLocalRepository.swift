//
//  FavouriteLocalRepository.swift
//  MyVenues
//
//  Created by Usman on 06/02/2026.
//

import Foundation

protocol FavouriteRepositoryProtocol: Sendable {
    var favouriteIds: Set<String> { get async }
    
    func isFavourite(id: String) async -> Bool
    func updateFavourite(id: String) async -> Bool
}

actor FavouriteLocalRepository {
    private let storageKey: String
    private let defaults: UserDefaults
    
    init(
        storageKey: String = "com.myvenues.favourites.defaultkey",
        defaults: UserDefaults = .standard
    ) {
        self.storageKey = storageKey
        self.defaults = defaults
    }
}

// MARK: - Extension

extension FavouriteLocalRepository: FavouriteRepositoryProtocol {
    var favouriteIds: Set<String> {
        let array = defaults.stringArray(forKey: storageKey) ?? []
        return Set(array)
    }
    
    func isFavourite(id: String) -> Bool {
        return favouriteIds.contains(id)
    }
    
    func updateFavourite(id: String) -> Bool {
        var favourites = favouriteIds
        let isFavourite: Bool // Indicates whether the venue is now a favourite
        
        if favourites.contains(id) {
            favourites.remove(id)
            isFavourite = false
        } else {
            favourites.insert(id)
            isFavourite = true
        }
        
        // Save back to storage
        defaults.set(Array(favourites), forKey: storageKey)
        
        // Return the source of truth
        return isFavourite
    }
}
