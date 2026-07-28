//
//  APIClient+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Testing
import Networking
import Foundation
@testable import MyVenues

actor MockAPIClient: APIClientProtocol {
    private(set) var request: URLRequest
    private let urlSession: URLSessionProtocol
    
    init(
        request: URLRequest,
        urlSession: URLSessionProtocol
    ) {
        self.request = request
        self.urlSession = urlSession
    }
    
    public func fetch(_ request: URLRequest) async throws -> (Data, HTTPURLResponse) {
        self.request = request
        
        let (data, _) = try await urlSession.data(for: request, delegate: nil)
     
        return (data, HTTPURLResponse())
    }
}
