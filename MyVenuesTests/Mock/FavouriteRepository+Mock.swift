//
//  FavouriteRepository+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Testing
@testable import MyVenues

actor MockFavouriteRepository: FavouriteRepositoryProtocol {
    private var favouritesIDs: Set<String>

    init(
        ids: Set<String>
    ) {
        self.favouritesIDs = ids
    }

    var favouriteIds: Set<String> {
        return favouritesIDs
    }
    
    func isFavourite(id: String) -> Bool {
        favouritesIDs.contains(id)
    }

    func updateFavourite(id: String) -> Bool {
        if favouritesIDs.contains(id) {
            favouritesIDs.remove(id)
            return false
        } else {
            favouritesIDs.insert(id)
            return true
        }
    }
}
