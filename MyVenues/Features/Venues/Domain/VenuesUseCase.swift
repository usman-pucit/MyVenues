//
//  VenuesUseCase.swift
//  MyVenues
//
//  Created by Usman on 03/02/2026.
//

import Foundation

// MARK: - Protocol

protocol VenuesUseCaseProtocol: Sendable {
    func fetchVenues(for location: Location) async throws -> [MV.Domain.Venue]
    func updateFavourite(id: String) async -> Bool
}

// MARK: - Class

final class VenuesUseCase {
    private let venuesRepository: VenuesRepositoryProtocol
    private let favouritesRepository: FavouriteRepositoryProtocol
    private let venuesLimit: Int
    
    init(
        venuesRepository: VenuesRepositoryProtocol,
        favouritesRepository: FavouriteRepositoryProtocol = FavouriteLocalRepository(),
        venuesLimit: Int = 15 // Default limit
    ) {
        self.venuesRepository = venuesRepository
        self.favouritesRepository = favouritesRepository
        self.venuesLimit = venuesLimit
    }
}

// MARK: - Extension

extension VenuesUseCase: VenuesUseCaseProtocol {
    func fetchVenues(for location: Location) async throws -> [MV.Domain.Venue] {
        // Run both fetches in parallel
        async let venuesTask = venuesRepository.fetchVenues(for: location)
        async let favouritesTask = favouritesRepository.favouriteIds
        
        // Await both results together
        let (allVenues, favouriteIDs) = try await (venuesTask, favouritesTask)
        
        // Apply the business rule: return only up to venuesLimit venues
        // Update the venues with their favourite status
        return allVenues.prefix(venuesLimit).map { venue in
            var updated = venue
            updated.isFavourite = favouriteIDs.contains(venue.id)
            return updated
        }
    }
    
    func updateFavourite(id: String) async -> Bool {
        await favouritesRepository.updateFavourite(id: id)
    }
}
