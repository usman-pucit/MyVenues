//
//  Venue.Domain+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Testing
@testable import MyVenues

extension MV.Domain.Venue {
    static func mock(
        id: String = "1",
        name: String = "Venue",
        shortDescription: String = "Desc",
        imageUrl: String = "https://example.com/1.png",
        isFavourite: Bool = false
    ) -> Self {
        .init(
            id: id,
            name: name,
            shortDescription: shortDescription,
            image: .init(imageURL: imageUrl),
            isFavourite: isFavourite
        )
    }
    
    static func mockList(_ size: Int = 20) -> [Self] {
        let venues = (1...size).map { index in
            MV.Domain.Venue(
                id: "v\(index)",
                name: "Venue \(index)",
                shortDescription: nil,
                image: .init(imageURL: "https://example.com/\(index).png"),
                isFavourite: false
            )
        }
        
        return venues
    }
}
