//
//  Venues+Domain.swift
//  MyVenues
//
//  Created by Usman on 04/02/2026.
//

import Foundation

// MARK: - Domain Models

extension MV.Domain {
    struct Venue {
        let id: String
        let name: String
        let shortDescription: String?
        let image: VenueImage
        var isFavourite: Bool = false
    }
    
    struct VenueImage {
        let imageURL: String
    }
}

// MARK: - Normalizable

extension MV.DTO.Response: Normalizable {
    typealias Output = [MV.Domain.Venue]
    
    /// Normalizes the DTO response into an array of domain venues.
    ///
    /// This method iterates through each section and its items, extracting the venue information and associated image. It constructs domain `Venue` objects while ensuring that only valid venues (those with a non-nil `venue` property) are included in the output.
    /// - Returns: An array of `MV.Domain.Venue` objects normalized from the DTO response.
    ///
    func normalize() -> Output {
        return sections.flatMap { section in
            section.items.compactMap { item in
                guard let venueDTO = item.venue else {
                    return nil
                }
                
                return MV.Domain.Venue(
                    id: venueDTO.id,
                    name: venueDTO.name,
                    shortDescription: venueDTO.shortDescription,
                    image: item.image.normalize(),
                    isFavourite: false // Default to false from API response model
                )
            }
        }
    }
}

extension MV.DTO.VenueImage: Normalizable {
    typealias Output = MV.Domain.VenueImage
    
    /// Normalizes the DTO venue image into a domain venue image.
    /// This method simply maps the `url` property from the DTO to the `imageURL` property in the domain model.
    /// - Returns: A `MV.Domain.VenueImage` object normalized from the DTO.
    ///
    func normalize() -> Output {
        Output(imageURL: url)
    }
}
