//
//  VenuesUseCase+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Testing
@testable import MyVenues

// MARK: - Mocks

actor MockVenuesUseCase: VenuesUseCaseProtocol {
    private let result: Result<[MV.Domain.Venue], Error>
    private let favouriteResult: Bool
    private(set) var lastFetchLocation: Location?

    init(result: Result<[MV.Domain.Venue], Error>, favouriteResult: Bool) {
        self.result = result
        self.favouriteResult = favouriteResult
    }

    func fetchVenues(for location: Location) async throws -> [MV.Domain.Venue] {
        lastFetchLocation = location
    
        switch result {
        case .success(let venues):
            return venues
        case .failure(let error):
            throw error
        }
    }

    func updateFavourite(id: String) async -> Bool {
        favouriteResult
    }
}
