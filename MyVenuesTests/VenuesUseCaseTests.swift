//
//  VenuesUseCaseTests.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Testing
import Foundation
import Networking
@testable import MyVenues

@MainActor
@Suite("Unit tests for VenuesUseCase")
struct VenuesUseCaseTests {
    @Test("Test 1: Fetch venues, apply the limit")
    func testFetchVenuesWithLimit_withSuccess_expectVenuesWithLimit() async throws {
        // Given
        
        let mockLocation = Location.mockLocation
        let venuesRepository = try createMockVenuesRepository()
        let favourites = MockFavouriteRepository(ids: [])
        let sut = VenuesUseCase(
            venuesRepository: venuesRepository,
            favouritesRepository: favourites,
            venuesLimit: 15
        )
        
        // When
        
        let result = try await sut.fetchVenues(for: mockLocation)
        
        // Then
        
        #expect(result.count == 15)
        #expect(result.first?.id == "v1")
        #expect(result.last?.id == "v15")
        #expect(result.first(where: { $0.id == "v20" }) == nil)
    }
    
    @Test("Test 2: Fetch venues and expect error")
    func testFetchVenues_withFailure_expectError() async throws {
        // Given
        
        let mockLocation = Location.mockLocation
        
        let failureResult = Result<(Data, URLResponse), Error>.failure(APIError.invalidResponse)
        let request = URLRequest(url: URL(string: "https://api.example.com/venues")!)
        let mockSession = MockURLSession(result: failureResult)
        let mockApiClient = MockAPIClient(request: request, urlSession: mockSession)
        let repository = MockVenuesRepository(apiClient: mockApiClient, request: request, isReachable: true)
        let favourites = MockFavouriteRepository(ids: [])
        let sut = VenuesUseCase(
            venuesRepository: repository,
            favouritesRepository: favourites,
            venuesLimit: 15
        )
        
        await #expect {
            // When
            try await sut.fetchVenues(for: mockLocation)
        } throws: { error in
            // Then
            guard let apiError = error as? APIError else { return false }
            return apiError == .invalidResponse
        }
    }
    
    @Test("Test 3: Fetch venues with limit and apply favourite ids")
    func testFetchVenues_withSuccess_expectVenuesWithFavouriteValues() async throws {
        // Given
        
        let mockLocation = Location.mockLocation
        let venuesRepository = try createMockVenuesRepository()
        let favourites = MockFavouriteRepository(ids: [
            "v1",
            "v6",
            "v7",
            "v11",
            "v14",
        ])
        
        let sut = VenuesUseCase(
            venuesRepository: venuesRepository,
            favouritesRepository: favourites,
            venuesLimit: 15
        )
        
        // When
        
        let result = try await sut.fetchVenues(for: mockLocation)
        
        // Then
        
        #expect(result.count == 15)
        #expect(result.first?.id == "v1")
        #expect(result.last?.id == "v15")
        #expect(result.first(where: { $0.id == "v1" })?.isFavourite == true)
        #expect(result.first(where: { $0.id == "v7" })?.isFavourite == true)
        #expect(result.first(where: { $0.id == "v14" })?.isFavourite == true)
    }
    
    @Test("Test 4: Test update favourite venue in the repository")
    func testUpdateFavourite_withUpdate_expectFavouriteStateUpdated() async {
        // Given
        
        let repository = MockVenuesRepository(result: .success([]))
        let favourites = MockFavouriteRepository(ids: [])
        let sut = VenuesUseCase(venuesRepository: repository, favouritesRepository: favourites)
        
        // When
        
        let oldValue = await favourites.isFavourite(id: "v1")
        let newValue = await sut.updateFavourite(id: "v1")
        
        // Then
        
        #expect(oldValue != newValue)
        #expect(await favourites.isFavourite(id: "v1") == newValue)
    }
}

extension VenuesUseCaseTests {
    // Setup dependencies
    func createMockVenuesRepository(size: Int = 20) throws -> MockVenuesRepository {
        let mockResponse = MV.DTO.Response.mock(size) // 20 venue items
        let successResult = Result<(Data, URLResponse), Error>.success((try JSONEncoder().encode(mockResponse), URLResponse()))
        let request = URLRequest(url: URL(string: "https://api.example.com/venues")!)
        let mockSession = MockURLSession(result: successResult)
        let mockApiClient = MockAPIClient(request: request, urlSession: mockSession)
        let repository = MockVenuesRepository(apiClient: mockApiClient, request: request, isReachable: true)
        
        return repository
    }
}
