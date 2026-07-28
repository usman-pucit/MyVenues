//
//  NetworkMonitor.swift
//  Networking
//
//  Created by Usman on 03/02/2026.
//

import Network
import Foundation

// MARK: - Protocol

/// A protocol defining the interface for monitoring network connectivity status.
/// The `isReachable` property indicates whether the network is currently reachable.///
///
@MainActor
public protocol NetworkMonitorProtocol: Sendable {
    var isReachable: Bool { get }
}

// MARK: - Class

/// A class that monitors the network connectivity status using NWPathMonitor.
/// This class is designed to be used as a shared instance (singleton) across the app, providing real-time updates on network status changes.
/// The `isReachable` property is marked as `@Published` to allow SwiftUI views to reactively update based on network status changes.
///
@MainActor
@Observable
public final class NetworkMonitor: NetworkMonitorProtocol {
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue.global(qos: .background)
    
    /// `isReachable` indicates whether the network is currently reachable. It is updated in real-time based on the network status changes detected by NWPathMonitor.
    public var isReachable: Bool = true
    
    public init() {
        self.startMonitoring()
    }
    
    deinit {
        monitor.cancel()
    }
    
    private func startMonitoring() {
        monitor.pathUpdateHandler = { [weak self] path in
            Task { @MainActor in
                self?.isReachable = path.status == .satisfied
            }
        }
        monitor.start(queue: queue)
    }
}
