//
//  NetworkError.swift
//  Networking
//
//  Created by Usman on 04/02/2026.
//

import Foundation

/// An enumeration representing network-related errors that can occur during network operations.
public enum NetworkError: Error, LocalizedError {
    
    /// Indicates that the network is not reachable.
    case notReachable
    
    /// A user-friendly description of the network error.
    public var errorDescription: String? {
        switch self {
            case .notReachable: return "You’re currently offline. Please check your internet connection and try again."
        }
    }
}
