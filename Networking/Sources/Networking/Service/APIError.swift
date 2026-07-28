//
//  APIError.swift
//  Networking
//
//  Created by Usman on 03/02/2026.
//

import Foundation

/// An enumeration representing possible errors that can occur during API requests.
/// This enum conforms to `Error`, `Equatable`, and `LocalizedError` to provide detailed error information.
public enum APIError: Error, Equatable, LocalizedError {
    
    /// Indicates that the server returned an invalid response.
    case invalidResponse
    
    /// Indicates that the server returned an error status code.
    /// The associated value `code` represents the HTTP status code returned by the server.
    case statusError(code: Int)
    
    /// A human-readable description of the error.
    ///  This property provides specific messages based on the type of error, including detailed explanations for common HTTP status codes.
    public var errorDescription: String? {
        switch self {
        case .invalidResponse: return "The server returned an invalid response."
        case .statusError(let code): return statusMessage(for: code)
        }
    }
}

extension APIError {
    private func statusMessage(for code: Int) -> String {
        switch code {
        case 400:
            return "Bad request. Please try again."

        case 401:
            return "You’re not authorized. Please log in again."

        case 403:
            return "You don’t have permission to perform this action."

        case 404:
            return "The requested resource was not found."

        case 408:
            return "The request timed out. Please try again."

        case 500...599:
            return "Server error. Please try again later."

        default:
            return "Unexpected server error (\(code))."
        }
    }
}
