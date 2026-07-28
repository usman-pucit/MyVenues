//
//  RequestBuilder+Extension.swift
//  MyVenues
//
//  Created by Usman on 04/02/2026.
//

import Foundation
import Networking

extension RequestBuilder {
    static func venues(
        latitutde: Double,
        longitude: Double
    ) throws -> URLRequest {
        let request = RequestBuilder(
            host: EnvironmentConfig.baseURL,
            path: "/v1/pages/restaurants",
            scheme: "https",
            queryItems: [
                .init(name: "lat", value: "\(latitutde)"),
                .init(name: "lon", value: "\(longitude)"),
            ]
        )
        
        return try request.build()
    }
}
