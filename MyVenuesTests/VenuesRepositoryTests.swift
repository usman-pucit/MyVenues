//
//  VenuesRepositoryTests.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Foundation
import Testing
import Networking
@testable import MyVenues

@MainActor
@Suite("Unit tests for VenuesRepository")
struct VenuesRepositoryTests {

    @Test("Test 1: Fetch venues with network not reachable")
    func testFetchVenues_withNetworkUnreachable_expectNotReachableError() async {
        // Given
        
        let mockSession = MockURLSession(result: .failure(APIError.invalidResponse))
        let request = URLRequest(url: URL(string: "https://api.example.com/venues")!)
        let apiClient = MockAPIClient(request: request, urlSession: mockSession)
        let monitor = MockNetworkMonitor(isReachable: false)
        let sut = VenuesRepository(apiClient: apiClient, networkMonitor: monitor)
        
        await #expect {
            // When
            
            try await sut.fetchVenues(for: Location.mockLocation)
        } throws: { error in
            // Then
            
            guard let networkError = error as? NetworkError else { return false }
            return networkError == .notReachable
        }
    }
}
