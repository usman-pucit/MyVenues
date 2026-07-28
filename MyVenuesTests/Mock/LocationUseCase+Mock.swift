//
//  LocationUseCase+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Testing
@testable import MyVenues

actor MockLocationUseCase: LocationUpdateUseCaseProtocol {
    private let locations: [Location]

    init(locations: [Location]) {
        self.locations = locations
    }

    func startLocationUpdates() async -> AsyncStream<Location> {
        let locations = self.locations
        return AsyncStream { continuation in
            locations.forEach { continuation.yield($0) }
            continuation.finish()
        }
    }

    func stopLocationUpdates() async { }

    func getCurrentLocation() async -> Location {
        return locations.last ?? Location(latitude: 0, longitude: 0)
    }
}
