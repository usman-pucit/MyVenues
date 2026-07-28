//
//  LocationUpdateUseCase.swift
//  MyVenues
//
//  Created by Usman on 05/02/2026.
//


import Foundation

// MARK: - Protocol

protocol LocationUpdateUseCaseProtocol: Sendable {
    func startLocationUpdates() async -> AsyncStream<Location>
    func stopLocationUpdates() async
    func getCurrentLocation() async -> Location
}

// MARK: - Class

final class LocationUpdateUseCase {
    private let locationService: LocationUpdateServiceProtocol
    
    init(
        locationService: LocationUpdateServiceProtocol = LocationService()
    ) {
        self.locationService = locationService
    }
}

// MARK: - Extension

extension LocationUpdateUseCase: LocationUpdateUseCaseProtocol {
    func startLocationUpdates() async -> AsyncStream<Location> {
        await locationService.startLocationService()
    }
    
    func stopLocationUpdates() async {
        await locationService.stopLocationService()
    }
    
    func getCurrentLocation() async -> Location {
        await locationService.currentLocation
    }
}
