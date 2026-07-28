//
//  DSTextModel.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import SwiftUI

/// A model representing the properties and styles for a customizable text view in the design system.
/// This model encapsulates various attributes such as text style, colors, alignment, accessibility information, and text formatting options. It is designed to be used with a corresponding view that renders text according to these specifications.
///
public struct DSTextModel: Sendable {
    public let style: DSTextStyle
    public let foregroundColor: Color
    public let backgroundColor: Color
    public let alignment: TextAlignment
    public let accessibilityLabel: String?
    public let accessibilityHint: String?
    public let isBold: Bool
    public let isItalic: Bool
    public let isUnderlined: Bool
    public let truncateMode: Text.TruncationMode
    
    /// Initializes a new instance of `DSTextModel` with the specified parameters.
    ///
    /// - Parameters:
    ///  - style: The `DSTextStyle` that defines the font and line limit
    ///  - foregroundColor: The `DSColors` that defines the color palette for the text. This is a required parameter.
    ///  - backgroundColor: The `DSColors` that defines the background color for the text. Default is `.dsTransparent`.
    ///  - alignment: The `TextAlignment` that defines the text alignment. Default is
    ///  `.leading`.
    ///  - accessibilityLabel: An optional string that provides a label for accessibility purposes.
    ///  - accessibilityHint: An optional string that provides additional context for accessibility.
    ///  - isBold: A Boolean value that determines whether the text should be bold. Default is `false`.
    ///  - isItalic: A Boolean value that determines whether the text should be italic.
    ///  - isUnderlined: A Boolean value that determines whether the text should be underlined. Default is `false`.
    ///  - truncateMode: The `Text.TruncationMode` that defines how the text should be truncated when it exceeds the available space. Default is `.tail`.
    ///  - Returns: A `DSTextModel` instance configured with the provided parameters.
    ///
    init(
        style: DSTextStyle,
        foregroundColor: Color,
        backgroundColor: Color = .dsTransparent,
        alignment: TextAlignment = .leading,
        accessibilityLabel: String?,
        accessibilityHint: String? = nil,
        isBold: Bool = false,
        isItalic: Bool = false,
        isUnderlined: Bool = false,
        truncateMode: Text.TruncationMode = .tail
    ) {
        self.style = style
        self.foregroundColor = foregroundColor
        self.backgroundColor = backgroundColor
        self.alignment = alignment
        self.accessibilityLabel = accessibilityLabel
        self.accessibilityHint = accessibilityHint
        self.isBold = isBold
        self.isItalic = isItalic
        self.isUnderlined = isUnderlined
        self.truncateMode = truncateMode
    }
}
