//
//  URLSession+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Testing
import Networking
import Foundation
@testable import MyVenues

actor MockURLSession: URLSessionProtocol {
    private let result: Result<(Data, URLResponse), Error>

    init(result: Result<(Data, URLResponse), Error>) {
        self.result = result
    }
    
    func data(for request: URLRequest, delegate: (any URLSessionTaskDelegate)?) async throws -> (Data, URLResponse) {
        switch self.result {
        case .success((let data, let response)):
            return (data, response)
        case .failure(let error):
            throw error
        }
    }
}
