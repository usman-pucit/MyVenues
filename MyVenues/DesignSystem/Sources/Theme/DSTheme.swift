//
//  DSTheme.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import Foundation

/// `DSTheme` encapsulates the design system's theme, including colors, typography, spacing, corner radius, and dimensions.
public struct DSTheme: Sendable {
    
    /// The color palette used in the theme.
    public let colors: DSColors
    
    /// The typography styles used in the theme.
    public let typography: DSTypography
    
    /// The spacing values used in the theme.
    public let spacing: DSSpacing
    
    /// The corner radius values used in the theme.
    public let cornerRadius: DSRadius
    
    /// The dimensions used in the theme.
    public let dimensions: DSDimensions
    
    /// Initializes a new instance of `DSTheme` with the specified design system components.
    ///
    /// - Parameters:
    ///   - colors: The color palette used in the theme.
    ///   - typography: The typography styles used in the theme.
    ///   - spacing: The spacing values used in the theme.
    ///   - cornerRadius: The corner radius values used in the theme.
    ///   - dimensions: The dimensions used in the theme.
    ///   - Returns: A `DSTheme` instance configured with the provided design system components.
    init(
        colors: DSColors = .default,
        typography: DSTypography = .default,
        spacing: DSSpacing = .default,
        cornerRadius: DSRadius = .default,
        dimensions: DSDimensions = .default
    ) {
        self.colors = colors
        self.typography = typography
        self.spacing = spacing
        self.cornerRadius = cornerRadius
        self.dimensions = dimensions
    }
}

extension DSTheme {
    /// The default theme instance with standard design system components.
    public static let `default` = DSTheme(
        colors: DSColors.default,
        typography: DSTypography.default,
        spacing: DSSpacing.default,
        cornerRadius: DSRadius.default,
        dimensions: DSDimensions.default
    )
}
