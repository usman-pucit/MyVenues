//
//  LocationService.swift
//  MyVenues
//
//  Created by Usman on 05/02/2026.
//


import Foundation

// MARK: - Protocol

protocol LocationUpdateServiceProtocol: Sendable {
    var currentLocation: Location { get async }
    func startLocationService() async -> AsyncStream<Location>
    func stopLocationService() async
}

// MARK: - Actor

actor LocationService {
    private let locationProvider: LocationProviderProtocol
    private let updateInterval: TimeInterval
    private let locations: [Location]
    private var currentIndex: Int = 0
    private var updateTask: Task<Void, Never>?
    
    init(
        locationProvider: LocationProviderProtocol = DefaultLocationProvider(),
        updateInterval: TimeInterval = 10.0
    ) {
        self.locationProvider = locationProvider
        self.updateInterval = updateInterval
        self.locations = locationProvider.getLocations()
    }
    
    // MARK: - Private Methods
    
    private func moveToNext() -> Location {
        currentIndex = (currentIndex + 1) % locations.count
        return locations[currentIndex]
    }
    
    private func storeTask(_ task: Task<Void, Never>) {
        self.updateTask = task
    }
    
    private func stopUpdateTask() {
        updateTask?.cancel()
        updateTask = nil
    }
}

// MARK: - Extension

extension LocationService: LocationUpdateServiceProtocol {
    
    /// The current location from the list of locations
    /// Provided by the `LocationProvider`. This is used to provide an initial location when starting the location service.
    ///
    var currentLocation: Location {
        locations[currentIndex]
    }
    
    /// Starts the location service and returns an asynchronous stream of location updates.
    /// The stream yields the current location immediately and then continues to yield new locations at regular intervals defined by `updateInterval`.
    /// The location updates are simulated by cycling through the list of locations provided by the `LocationProvider`.
    ///
    func startLocationService() async -> AsyncStream<Location> {
        // Stop any existing update task before starting a new one
        stopUpdateTask()
        
        return AsyncStream { [weak self] continuation in
            guard let self = self else {
                continuation.finish()
                return
            }
            
            // Start a new task to simulate location updates
            let task = Task {
                let initialLocation = await self.currentLocation
                let interval = self.updateInterval
                
                // Yield the initial location immediately
                continuation.yield(initialLocation)
                
                // Continuously yield new locations at regular intervals
                while !Task.isCancelled {
                    do {
                        try await Task.sleep(nanoseconds: UInt64(interval * 1_000_000_000))
                        guard !Task.isCancelled else { break }
                        
                        // Move to the next location and yield it
                        let nextLocation = await self.moveToNext()
                        
                        // Yield the next location to the stream
                        continuation.yield(nextLocation)
                    } catch {
                        break
                    }
                }
                
                continuation.finish()
            }
            
            // Store the task to manage its lifecycle
            Task { await self.storeTask(task) }
            
            // Handle termination of the async stream to ensure the location updates are stopped when the stream is finished
            continuation.onTermination = { [weak self] _ in
                Task { await self?.stopLocationService() }
            }
        }
    }
    
    /// Stops the location service and cancels any ongoing location update tasks.
    func stopLocationService() async {
        stopUpdateTask()
    }
}
