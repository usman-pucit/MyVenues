//
//  RequestError.swift
//  Networking
//
//  Created by Usman on 04/02/2026.
//

import Foundation

/// Errors that can occur during a network request.
public enum RequestError: Error, LocalizedError {
    
    /// Indicates that the URL provided for the network request was invalid.
    case invalidURL
    
    /// Represents an unknown error with an associated message describing the error.
    case unknown(String)
    
    /// A human-readable description of the error.
    public var errorDescription: String? {
        switch self {
        case .invalidURL: return "The URL provided was invalid."
        case .unknown(let message): return "Error: \(message)"
        }
    }
}
