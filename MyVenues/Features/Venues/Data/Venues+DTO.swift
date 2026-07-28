//
//  Venues+API.swift
//  MyVenues
//
//  Created by Usman on 04/02/2026.
//

import Foundation

extension MV.DTO {
    public struct Response: Decodable {
        let sections: [Section]
    }
    
    public struct Section: Decodable {
        let items: [SectionItem]
    }
    
    public struct SectionItem: Decodable {
        let venue: Venue?
        let image: VenueImage
    }
    
    public struct Venue: Decodable {
        let id: String
        let name: String
        let shortDescription: String?
        
        enum CodingKeys: String, CodingKey {
            case id
            case name
            case shortDescription = "short_description"
        }
    }

    public struct VenueImage: Decodable {
        let url: String
    }
}
