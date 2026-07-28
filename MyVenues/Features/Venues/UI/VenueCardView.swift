//
//  VenueCardView.swift
//  MyVenues
//
//  Created by Usman on 05/02/2026.
//

import SwiftUI

// MARK: - Card View

struct VenueCardView: View {
    @Environment(\.dsTheme) private var theme
    private let venue: MV.UI.Venue
    private let action: (MV.UI.Venue) -> Void
    
    /// Initializes a new `VenueCardView` with the given venue and action.
    /// - Parameters:
    ///   - venue: The venue to display in the card.
    ///   - action: A closure that will be called when the favorite button is tapped, passing the venue as a parameter.
    init(
        venue: MV.UI.Venue,
        action: @escaping (MV.UI.Venue) -> Void
    ) {
        self.venue = venue
        self.action = action
    }
    
    var body: some View {
        HStack(alignment: .center, spacing: theme.spacing.md) {
            
            // Venue image
            VenueCardImageView(imageURL: venue.imageURL)
                .frame(width: theme.dimensions.md, height: theme.dimensions.md)
                .clipShape(RoundedRectangle(cornerRadius: theme.cornerRadius.r3))
                .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: theme.spacing.xxs) {
                // Headline text with truncation and bold styling
                DSText(
                    text: venue.name,
                    textModel: .init(
                        style: theme.typography.headline,
                        foregroundColor: theme.colors.dsPrimary,
                        accessibilityLabel: nil,
                        isBold: true,
                        truncateMode: .tail
                    )
                )
                
                // Description tex
                DSText(
                    text: venue.description,
                    style: theme.typography.body,
                    color: theme.colors.dsSecondary,
                    accessibilityLabel: nil
                )
            }
            .accessibilityElement(children: .combine)
            
            Spacer()
            
            // Favorite button
            Button(action: {
                action(venue)
            }) {
                Image(systemName: venue.isFavourite ? "heart.fill" : "heart")
                    .foregroundColor(theme.colors.dsPrimary)
                    .font(.system(size: 22))
                    .symbolEffect(.bounce, value: venue.isFavourite)
            }
            .buttonStyle(.plain)
            .sensoryFeedback(venue.isFavourite ? .success : .selection, trigger: venue.isFavourite)
            .accessibilityAddTraits(venue.isFavourite ? .isSelected : [])
            .accessibilityLabel(venue.isFavourite ? "ax_venue_favorite_remove" : "ax_venue_favorite_add")
            .accessibilityHint("ax_venue_favorite_toggle_hint")
        }
        .padding(.vertical, theme.spacing.xs)
    }
}

// MARK: - Card ImageView

struct VenueCardImageView: View {
    @Environment(\.dsTheme) private var theme
    let imageURL: URL?
    
    var body: some View {
        AsyncImage(url: imageURL) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .transition(.opacity.combined(with: .scale))
            case .failure, .empty:
                theme.colors.dsGray.light
            @unknown default:
                EmptyView()
            }
        }
        .aspectRatio(contentMode: .fill)
        .clipped()
    }
}

// MARK: - Preview

#Preview {
    VenueCardView(
        venue: .init(
            id: "1",
            name: "Venue Name",
            description: "Venue Description",
            imageURL: nil,
            isFavourite: false
        ),
        action: { _ in }
    )
}
