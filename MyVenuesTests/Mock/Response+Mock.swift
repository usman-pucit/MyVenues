//
//  Response+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Foundation
@testable import MyVenues

extension MV.DTO.Response {
    static func mock(_ venuesCount: Int = 2) -> MV.DTO.Response {
        let mockedItems = (1...venuesCount).map { index in
            MV.DTO.SectionItem(
                venue: .init(
                    id: "v\(index)",
                    name: "Venue \(index)",
                    shortDescription: "Venue \(index) short description"
                ),
                image: .init(
                    url: "https://via.placeholder.com/\(index)"
                )
            )
        }
        
        return .init(sections: [
            .init(items: mockedItems)
        ])
    }
}

// MARK: - Encodable

extension MV.DTO.Response: @retroactive Encodable {
    private enum CodingKeys: String, CodingKey {
        case sections
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(sections, forKey: .sections)
    }
}

extension MV.DTO.Section: @retroactive Encodable {
    private enum CodingKeys: String, CodingKey {
        case items
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(items, forKey: .items)
    }
}

extension MV.DTO.SectionItem: @retroactive Encodable {
    private enum CodingKeys: String, CodingKey {
        case venue, image
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(venue, forKey: .venue)
        try container.encode(image, forKey: .image)
    }
}

extension MV.DTO.Venue: @retroactive Encodable {
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(shortDescription, forKey: .shortDescription)
    }
}

extension MV.DTO.VenueImage: @retroactive Encodable {
    private enum CodingKeys: String, CodingKey {
        case url
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(url, forKey: .url)
    }
}
