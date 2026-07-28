//
//  DependencyContainer.swift
//  MyVenues
//
//  Created by Usman on 04/02/2026.
//

import Foundation
import Networking

@MainActor
struct DependencyContainer {
    static let networkMonitor = NetworkMonitor()
    
    static func makeVenuesViewModel() -> VenuesViewModel {
        let venuesRepository = VenuesRepository(networkMonitor: networkMonitor)
        let useCase = VenuesUseCase(venuesRepository: venuesRepository)
        let locationUseCase = LocationUpdateUseCase()
        return VenuesViewModel(useCase: useCase, locationUseCase: locationUseCase)
    }
}
