//
//  File.swift
//  Networking
//
//  Created by Usman on 03/02/2026.
//

import Foundation

// MARK: - Protocol

/// A protocol defining the interface for decoding JSON data into Swift types.
/// The `decode` method takes raw JSON data and attempts to decode it into a specified type that conforms to `Decodable`.
/// This protocol is designed to be `Sendable`, making it safe to use across concurrent contexts, such as in asynchronous operations or multi-threaded environments.
public protocol JSONMapperProtocol: Sendable {
    func decode<T: Decodable>(from data: Data) throws -> T
}

// MARK: - Class

/// A concrete implementation of `JSONMapperProtocol` that uses `JSONDecoder` to decode JSON data.
///
public struct JSONMapper {
    private let decoder: JSONDecoder
    
    /// Initializes a new instance of `JSONMapper` with an optional `JSONDecoder`.
    /// - Parameter decoder: An instance of `JSONDecoder` to use for decoding JSON data
    ///
    public init(
        decoder: JSONDecoder = JSONDecoder()
    ) {
        self.decoder = decoder
    }
}

// MARK: -  Extension

extension JSONMapper: JSONMapperProtocol {
    
    /// Decodes the given JSON data into a specified type that conforms to `Decodable`.
    /// - Parameter data: The raw JSON data to decode.
    /// - Returns: An instance of the specified type decoded from the JSON data.
    /// 
    public func decode<T: Decodable>(from data: Data) throws -> T {
        try decoder.decode(T.self, from: data)
    }
}
