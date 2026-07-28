//
//  DSTextStyle.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import SwiftUI

/// `DSTextStyle` defines a standardized text style including font size, weight, line limit, and scaling options for consistent typography across the application.
public struct DSTextStyle: Sendable {
    /// The font size for the text style.
    public let size: CGFloat
    
    /// The font weight for the text style, such as `.regular`, `.bold`, etc.
    public let weight: Font.Weight
    
    /// The maximum number of lines for the text. If `nil`, the text can use as many lines as needed.
    public let lineLimit: Int?
    
    /// The minimum scale factor for the text, allowing the text to shrink to fit within its bounds. If `nil`, the text will not scale down.
    public let minScaleFactor: CGFloat?

    /// Initializes a new instance of `DSTextStyle` with the specified properties.
    ///
    /// - Parameters:
    ///   - size: The font size for the text style.
    ///   - weight: The font weight for the text style.
    ///   - lineLimit: The maximum number of lines for the text.
    ///   - minScaleFactor: The minimum scale factor for the text.
    public init(
        size: CGFloat,
        weight: Font.Weight,
        lineLimit: Int? = nil,
        minScaleFactor: CGFloat? = nil
    ) {
        self.size = size
        self.weight = weight
        self.lineLimit = lineLimit
        self.minScaleFactor = minScaleFactor
    }

    /// The SwiftUI font representation of the text style.
    /// This computed property generates a `Font` based on the specified size and weight, allowing for easy integration with SwiftUI views.
    public var font: Font {
        .system(size: size, weight: weight)
    }
}
