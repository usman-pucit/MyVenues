//
//  VenuesViewModel.swift
//  MyVenues
//
//  Created by Usman on 03/02/2026.
//

import Foundation

// MARK: - Protocol

@MainActor
protocol VenuesViewModelProtocol {
    // The current state of the view, which can be observed by the View layer
    var viewState: VenuesViewModel.ViewState { get }
    
    // Lifecycle methods to manage location tracking
    func startVenuesTracking() async
    func stopVenuesTracking()
    func refreshVenuesTracking() async
    func retryVenuesTracking()
    
    // Toggle favourite status for a venue
    func toggleFavourite(for venue: MV.UI.Venue)
}

// MARK: - Class
@Observable
@MainActor
final class VenuesViewModel {
    
    /// The different states that the view can be in, which will determine what is displayed to the user
    /// - loading: The view is currently loading data
    /// - success: The view has successfully loaded venues
    /// - failure: An error occurred while loading venues, with the associated error message
    /// - empty: The view has successfully loaded but there are no venues to display
    ///
    enum ViewState: Equatable {
        case loading
        case success(venues: [MV.UI.Venue])
        case failure(error: String)
        case empty
    }
    
    private let useCase: VenuesUseCaseProtocol
    private let locationUseCase: LocationUpdateUseCaseProtocol
    private var retryTask: Task<Void, Never>?
    private var currentLocation: Location?
    private(set) var viewState: ViewState = .loading
    private var lastestVenues: [MV.UI.Venue] = []
    
    init(
        useCase: VenuesUseCaseProtocol,
        locationUseCase: LocationUpdateUseCaseProtocol
    ) {
        self.useCase = useCase
        self.locationUseCase = locationUseCase
    }
    
    // MARK: - Private Methods
    
    /// Fetch venues for a given location and update the view state accordingly
    /// - Parameter location: The location for which to fetch venues
    ///
    private func fetchVenues(for location: Location) async {
        let startTime = Date()
        
        do {
            let venues = try await useCase.fetchVenues(for: location)
            let normalizedVenues = venues.map { $0.normalize() }
            lastestVenues = normalizedVenues
        
            // update the view state with latest venues
            updateViewState(venues: lastestVenues)
        } catch {
            // Stop tracking venues when an error occurs and stop the location updates
            stopVenuesTracking()
                
            // Update the view state with error
            updateViewState(venues: [], error: error)
        }
    }
    
    /// Update the view state based on the venues and error provided.
    /// - Parameters:
    ///   - venues: The list of venues to display.
    ///   - error: An optional error that occurred during fetching venues. If provided, the view state will be set to failure with the error message.
    ///
    private func updateViewState(
        venues: [MV.UI.Venue],
        error: Error? = nil
    ) {
        if let error = error {
            viewState = .failure(error: error.localizedDescription)
        } else if !venues.isEmpty {
            viewState = .success(venues: venues)
        } else {
            viewState = .empty
        }
    }
}

// MARK: - VenuesViewModelProtocol

extension VenuesViewModel: VenuesViewModelProtocol {
    /// Start tracking venues based on location updates.
    ///
    func startVenuesTracking() async {
        viewState = .loading
        let stream = await locationUseCase.startLocationUpdates()
        
        // Listen for location updates and fetch venues accordingly
        for await location in stream {
            self.currentLocation = location // Store the current location to use for pull-to-refresh actionou
            await fetchVenues(for: location)
        }
    }
    
    /// Stop tracking venues based on location updates.
    ///
    func stopVenuesTracking() {
        // Cancel the refresh task if it's still running
        retryTask?.cancel()
        retryTask = nil
        
        // Stop location updates to save resources
        Task {
            await locationUseCase.stopLocationUpdates()
        }
    }
    
    /// Refresh data on `Pull-to-Refresh` action
    /// This will fetch venues for the current location if available, otherwise it will attempt to get the current location first
    ///
    func refreshVenuesTracking() async {
        guard let location = currentLocation else {
            let location = await locationUseCase.getCurrentLocation()
            currentLocation = location
            await fetchVenues(for: location)
            return
        }
        
        await fetchVenues(for: location)
    }
    
    /// Retry fetching venues on error state.
    /// This will set the view state to loading and attempt to fetch venues again based on the current location.
    ///
    func retryVenuesTracking() {
        // Cancel existing retry task
        retryTask?.cancel()
        retryTask = nil
        
        retryTask = Task {
            await startVenuesTracking()
        }
    }
    
    /// Toggle the favourite status of a venue
    ///
    /// This method updates the UI immediately for a responsive user experience, while also keeping track of the expected state to handle any discrepancies that may arise from the asynchronous update operation.
    /// - Parameter venue: The venue for which the favourite status is to be toggled.
    ///
    func toggleFavourite(for venue: MV.UI.Venue) {
       // Update the favourite status in the UI data layer
        lastestVenues = lastestVenues.map { item in
            var mutableItem = item
            if item.id == venue.id { mutableItem.isFavourite.toggle() }
            return mutableItem
        }
        
        updateViewState(venues: lastestVenues)
        
        // Keep the expected state to match with the actual state returned from the use case. This is required to reset the UI state if the actual state is different than expected state.
        let expectedState = !venue.isFavourite
        
        Task {
            let actualState = await useCase.updateFavourite(id: venue.id)
            
            await MainActor.run {
                
                // Check if actual state and expected state is same
                // If not reset the UI state to actual state and update the UI.
                if actualState != expectedState {
                    lastestVenues = lastestVenues.map { item in
                        var mutableItem = item
                        if item.id == venue.id { mutableItem.isFavourite = actualState }
                        return mutableItem
                    }
                    updateViewState(venues: lastestVenues)
                }
            }
        }
    }
}
