//
//  Venues+Domain.swift
//  MyVenues
//
//  Created by Usman on 04/02/2026.
//

import Foundation

// MARK: - UI Model
extension MV.UI {
    struct Venue: Identifiable, Hashable {
        let id: String
        let name: String
        let description: String
        let imageURL: URL?
        var isFavourite: Bool
    }
}

// MARK: - Normalization
extension MV.Domain.Venue: Normalizable {
    typealias Output = MV.UI.Venue
    
    /// Normalizes a `MV.Domain.Venue` into a `MV.UI.Venue`.
    func normalize() -> Output {
        Output(
            id: id,
            name: name,
            description: shortDescription ?? "description unavailable",
            imageURL: URL(string: image.imageURL),
            isFavourite: isFavourite
        )
    }
}
