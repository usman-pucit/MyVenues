//
//  APIClient.swift
//  Networking
//
//  Created by Usman on 03/02/2026.
//

import Foundation

// MARK: - Protocols

/// A protocol to abstract URLSession for easier testing and mocking.
public protocol URLSessionProtocol: Sendable {
    func data(for request: URLRequest, delegate: (any URLSessionTaskDelegate)?) async throws -> (Data, URLResponse)
}

/// A protocol defining the requirements for an API client.
public protocol APIClientProtocol: Sendable {
    func fetch(_ request: URLRequest) async throws -> (Data, HTTPURLResponse)
}

// MARK: APIClient

/// A concrete implementation of `APIClientProtocol` that uses a `URLSessionProtocol` to perform network requests.
///
public final class APIClient {
    private let session: URLSessionProtocol
    
    /// Initializes a new instance of `APIClient` with the given session.
    /// - Parameter session: An instance of `URLSessionProtocol` to use for performing network requests. Defaults to `URLSession.shared`.
    ///
    public init(session: URLSessionProtocol = URLSession.shared) {
        self.session = session
    }
}


// MARK: - Exntsions

/// Make URLSession conform to URLSessionProtocol to allow APIClient to use it directly, while still enabling easy mocking for testing purposes.
extension URLSession: URLSessionProtocol {}

/// Extension to conform APIClient to APIClientProtocol, implementing the fetch method to perform a network request and handle the response appropriately.
/// The method checks for a valid HTTP response and status code, throwing errors if the response is invalid or if the status code indicates an error.
extension APIClient: APIClientProtocol {
    
    /// Fetches data from the given URLRequest and returns the data along with the HTTPURLResponse.
    /// - Parameter request: The URLRequest to perform.
    /// - Returns: A tuple containing the fetched data and the HTTPURLResponse.
    /// - Throws: An `APIError.invalidResponse` if the response is not an HTTP
    /// 
    public func fetch(_ request: URLRequest) async throws -> (Data, HTTPURLResponse) {
        let (data, response) = try await session.data(for: request, delegate: nil)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw APIError.statusError(code: httpResponse.statusCode)
        }
        
        return (data, httpResponse)
    }
}
