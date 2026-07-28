//
//  JSONMapper+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Foundation
import Networking
@testable import MyVenues

struct MockJSONMapper: JSONMapperProtocol {
    func decode<T>(from data: Data) throws -> T where T : Decodable {
        try JSONDecoder().decode(T.self, from: data)
    }
}
