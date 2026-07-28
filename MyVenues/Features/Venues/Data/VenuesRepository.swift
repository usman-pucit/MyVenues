//
//  VenuesRepository.swift
//  MyVenues
//
//  Created by Usman on 03/02/2026.
//

import Foundation
import Networking

// MARK: - Protocol

protocol VenuesRepositoryProtocol: Sendable {
    func fetchVenues(for location: Location) async throws -> [MV.Domain.Venue]
}

// MARK: - Repository

final class VenuesRepository {
    private let apiClient: APIClientProtocol
    private let jsonMapper: JSONMapperProtocol
    private let networkMonitor: NetworkMonitorProtocol
    
    init(
        apiClient: APIClientProtocol = APIClient(),
        jsonMapper: JSONMapperProtocol = JSONMapper(),
        networkMonitor: NetworkMonitorProtocol
    ) {

        self.apiClient = apiClient
        self.jsonMapper = jsonMapper
        self.networkMonitor = networkMonitor
    }
}

extension VenuesRepository: VenuesRepositoryProtocol {
    func fetchVenues(for location: Location) async throws -> [MV.Domain.Venue] {
        // Step 1. Check network connectivity
        guard await networkMonitor.isReachable else {
            throw NetworkError.notReachable
        }
        
        // Step 2. Build the request
        let request = try RequestBuilder.venues(
            latitutde: location.latitude,
            longitude: location.longitude
        )
        
        // Step 3. Fetch data from the API
        let (data, _) = try await apiClient.fetch(request)
        
        // Step 4. Decode the response
        let response: MV.DTO.Response = try jsonMapper.decode(from: data)
        
        // Step 5. Normalize the response to domain models
        return response.normalize()
    }
}
