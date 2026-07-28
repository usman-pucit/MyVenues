//
//  DSColors.swift
//  MyVenues
//
//  Created by Usman on 07/02/2026.
//

import SwiftUI

/// `DSColors` provides a centralized way to manage your application's color palette,
public struct DSColors: Sendable {
    public let dsPrimary: Color
    public let dsSecondary: Color
    public let dsBlack: Color
    public let dsGray: DSOpacityWrapper
    public let dsTransparent: Color
    public let dsAccentColor: Color
    
    /// Initializes a new instance of `DSColors` with the provided color values.
    ///
    /// - Parameters:
    ///  - dsPrimary: The primary color used for main elements in the UI.
    ///  - dsSecondary: The secondary color used for accents and highlights.
    ///  - dsBlack: The black color used for text and other elements.
    ///  - dsGray: The gray color used for backgrounds and secondary elements. This is
    ///  wrapped in a `DSOpacityWrapper` to provide multiple opacity levels.
    ///  - dsTransparent: The transparent color used for backgrounds and overlays.
    ///  - dsAccentColor: The accent color used for highlights and interactive elements.
    ///
    public init(
        dsPrimary: Color,
        dsSecondary: Color,
        dsBlack: Color,
        dsGray: Color,
        dsTransparent: Color,
        dsAccentColor: Color
    ) {
        self.dsPrimary = dsPrimary
        self.dsSecondary = dsSecondary
        self.dsBlack = dsBlack
        self.dsGray = DSOpacityWrapper(base: dsGray)
        self.dsTransparent = dsTransparent
        self.dsAccentColor = dsAccentColor
    }
}

// MARK: - Default Palette

extension DSColors {
    /// The standard color palette mapped to the Asset Catalog.
    public static var `default`: DSColors {
        DSColors(
            dsPrimary: Color("DSPrimary"),
            dsSecondary: Color("DSSecondary"),
            dsBlack: Color("DSBlack"),
            dsGray: Color("DSGray"),
            dsTransparent: Color("DSTransparent"),
            dsAccentColor: Color("DSAccentColor")
        )
    }
}


