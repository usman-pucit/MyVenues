//
//  VenuesViewModelTests.swift
//  MyVenuesTests
//
//  Created by Usman on 03/02/2026.
//

import Testing
import Networking
@testable import MyVenues

@Suite("Unit tests for VenuesViewModel")
@MainActor
struct VenuesViewModelTests {

    @Test("Test 1: Venues tracking, when successful, updates view state to success")
    func testTrackingVenues_withSuccess_expectVenuesList() async {
        // Given
        
        let mockLocation = Location.mockLocation
        let mockVenues = [
            MV.Domain.Venue.mock(),
            MV.Domain.Venue.mock(id: "2", name: "Venue 2")
        ]

        let successResult: Result<[MV.Domain.Venue], Error> = .success(mockVenues)
        let useCase = MockVenuesUseCase(result: successResult, favouriteResult: true)
        let locationUseCase = MockLocationUseCase(locations: [mockLocation])
        let sut = VenuesViewModel(useCase: useCase, locationUseCase: locationUseCase)

        // When
        
        await sut.startVenuesTracking()

        // Then
        
        guard case let .success(venues) = sut.viewState else {
            #expect(Bool(false), "venues list was expected while received no results")
            return
        }

        #expect(venues.count == 2)
        #expect(venues.first?.id == "1")
    }

    @Test("Test 2: Venues tracking, when error, updates view state to failure")
    func testTrackingVenues_withFailure_expectError() async {
        // Given
        
        let mockLocation = Location.mockLocation
        let errorResult: Result<[MV.Domain.Venue], Error> = .failure(APIError.invalidResponse)
        let useCase = MockVenuesUseCase(result: errorResult, favouriteResult: true)
        let locationUseCase = MockLocationUseCase(locations: [mockLocation])
        let sut = VenuesViewModel(useCase: useCase, locationUseCase: locationUseCase)

        // When
        
        await sut.startVenuesTracking()

        // Then
        
        guard case .failure(let errorMessage) = sut.viewState else {
            #expect(Bool(false), "Error was expected while tracking venues")
            return
        }

        #expect(errorMessage == APIError.invalidResponse.localizedDescription)
    }

    @Test("Test 3: Refresh venues tracking, when success, fetches venues with current location")
    func testRefreshVenuesTracking_withSuccess_expectVenuesWithCurrentLocation() async {
        // Given
        let location = Location.mockLocation
        let mockVenues = [
            MV.Domain.Venue.mock()
        ]
        
        let successResult: Result<[MV.Domain.Venue], Error> = .success(mockVenues)
        let useCase = MockVenuesUseCase(result: successResult, favouriteResult: true)
        let locationUseCase = MockLocationUseCase(locations: [location])
        let sut = VenuesViewModel(useCase: useCase, locationUseCase: locationUseCase)

        // When
        await sut.refreshVenuesTracking()

        // Then
        let requestedLocation = await useCase.lastFetchLocation
        guard case let .success(venues) = sut.viewState else {
            #expect(Bool(false), "venues list was expected while received no results")
            return
        }

        #expect(venues.count == 1)
        #expect(requestedLocation == location)
    }

    @Test("Test 4: Toggle favourite venue tracking, when success, updates view state")
    func testToggleFavourite_withSuccess_expectUpdateViewState() async {
        // Given
        let location = Location.mockLocation
        let mockVenues = [
            MV.Domain.Venue.mock()
        ]

        let successResult: Result<[MV.Domain.Venue], Error> = .success(mockVenues)
        let useCase = MockVenuesUseCase(result: successResult, favouriteResult: true)
        let locationUseCase = MockLocationUseCase(locations: [location])
        let viewModel = VenuesViewModel(useCase: useCase, locationUseCase: locationUseCase)

        // When
        await viewModel.startVenuesTracking()

        // Then
        guard case let .success(venues) = viewModel.viewState, let first = venues.first else {
            #expect(Bool(false), "venues list was expected while received no results")
            return
        }

        let existingFavouriteState = first.isFavourite
        
        viewModel.toggleFavourite(for: first)

        guard case let .success(updated) = viewModel.viewState, let updatedFirst = updated.first else {
            #expect(Bool(false), "Updated venues list was expected while received no results")
            return
        }

        let newFavouriteState = updatedFirst.isFavourite
        #expect(newFavouriteState != existingFavouriteState)
        #expect(venues.count == updated.count)
    }
}
