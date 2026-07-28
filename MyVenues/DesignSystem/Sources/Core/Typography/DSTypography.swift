//
//  DSTypography.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import Foundation

/// `DSTypography` defines the typography styles used throughout the app, including title, headline, and body text styles.
public struct DSTypography: Sendable {
    
    /// The text style used for titles.
    public let title: DSTextStyle
    
    /// The text style used for headlines.
    public let headline: DSTextStyle
    
    /// The text style used for body text.
    public var body: DSTextStyle
    
    /// Initializes a new instance of `DSTypography` with the specified text styles.
    ///
    /// - Parameters:
    ///  - title: The `DSTextStyle` to be used for titles.
    ///  - headline: The `DSTextStyle` to be used for headlines.
    ///  - body: The `DSTextStyle` to be used for body text.
    ///
    public init(
        title: DSTextStyle,
        headline: DSTextStyle,
        body: DSTextStyle,
    ) {
        self.title = title
        self.headline = headline
        self.body = body
    }
}

public extension DSTypography {
    /// The default typography styles used throughout the app.
    /// These styles provide a consistent look and feel for titles, headlines, and body text.
    /// 
    static let `default` = DSTypography(
        title: DSTextStyle(size: 24, weight: .semibold, lineLimit: 1, minScaleFactor: 0.7),
        headline: DSTextStyle(size: 18, weight: .semibold, lineLimit: 1, minScaleFactor: 0.8),
        body: DSTextStyle(size: 16, weight: .regular, lineLimit: 2),
    )
}
