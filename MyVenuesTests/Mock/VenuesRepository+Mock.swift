//
//  VenuesRepository+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Testing
import Networking
import Foundation
@testable import MyVenues

actor MockVenuesRepository: VenuesRepositoryProtocol {
    private let apiClient: APIClientProtocol?
    private let jsonMapper: JSONMapperProtocol
    private let request: URLRequest?
    private let isReachable: Bool
    private let stubResult: Result<[MV.Domain.Venue], Error>?
    
    init(
        apiClient: APIClientProtocol? = nil,
        jsonMapper: JSONMapperProtocol = MockJSONMapper(),
        request: URLRequest? = nil,
        isReachable: Bool = true,
        result: Result<[MV.Domain.Venue], Error>? = nil
    ) {
        self.apiClient = apiClient
        self.jsonMapper = jsonMapper
        self.request = request
        self.isReachable = isReachable
        self.stubResult = result
    }

    func fetchVenues(for location: Location) async throws -> [MV.Domain.Venue] {
        if let result = stubResult {
            switch result {
            case .success(let venues):
                return venues
            case .failure(let error):
                throw error
            }
        } else {
            guard isReachable else {
                throw NetworkError.notReachable
            }
            
            guard let apiClient, let request else {
                throw RequestError.unknown("Invalid request or client")
            }
            
            let (data, _) = try await apiClient.fetch(request)
            let venues: MV.DTO.Response = try jsonMapper.decode(from: data)
            
            return venues.normalize()
        }
    }
}
