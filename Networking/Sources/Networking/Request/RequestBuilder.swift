//
//  RequestBuilder.swift
//  Networking
//
//  Created by Usman on 03/02/2026.
//

import Foundation

// MARK: - Protocol

/// A protocol that defines the requirements for building a URLRequest.
public protocol RequestBuilderProtocol {
    func build() throws -> URLRequest
}

// MARK: - Class

/// A struct that builds a URLRequest based on the provided components.
public struct RequestBuilder: RequestBuilderProtocol {
    private let host: String
    private let path: String
    private let scheme: String
    private let queryItems: [URLQueryItem]
    
    /// Initializes a new instance of `RequestBuilder` with the specified components.
    /// - Parameters:
    ///  - host: The host of the URL (e.g., "api.example.com")
    ///  - path: The path component of the URL (e.g., "/v1/resource")
    ///  - scheme: The URL scheme (default is "https")
    ///  - queryItems: An array of URLQueryItem to be included in the URL
    ///
    public init(
        host: String,
        path: String,
        scheme: String = "https",
        queryItems: [URLQueryItem] = []
    ) {
        self.host = host
        self.path = path
        self.scheme = scheme
        self.queryItems = queryItems
    }

    /// Builds and returns a URLRequest based on the provided components.
    /// - Throws: `RequestError.invalidURL` if the URL components do not form a valid URL.
    /// - Returns: A URLRequest constructed from the specified components.
    /// 
    public func build() throws -> URLRequest {
        var components = URLComponents()
        components.scheme = scheme
        components.host = host
        components.path = path
        components.queryItems = queryItems.isEmpty ? nil : queryItems
        
        guard let url = components.url else {
            throw RequestError.invalidURL
        }
        
        return URLRequest(url: url)
    }
}
