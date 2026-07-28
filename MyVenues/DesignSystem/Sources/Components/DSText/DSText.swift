//
//  DSText.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import SwiftUI

// MARK: - DSText View

/// A customizable text view that adheres to the design system's text styles and properties.
/// ## Example 1. Convenience Initializer:
/// ```swift
/// DSText(
///    text: "Hello, World!",
///    style: DSTheme.default.typography.headline,
///    color: .blue
///    )
///    ```
///
/// ## Example 2. Standard Initializer:
/// ```swift
/// DSText(
///   text: "Hello, World!",
///   textModel: DSTextModel(
///   style: DSTheme.default.typography.headline,
///   foregroundColor: .blue,
///   isBold: true,
///   truncateMode: .tail
///   )
///   )
///   ```
///
public struct DSText: View {
    public let text: String
    public let textModel: DSTextModel
    
    // MARK: - Initializers
    
    /// Convenience Initializer:
    ///
    /// - Parameters:
    /// - text: The string content to be displayed.
    /// - style: The `DSTextStyle` that defines the font and line limit.
    /// - color: The `Color` to be applied to the text.
    ///
    public init(
        text: String,
        style: DSTextStyle,
        color: Color,
        accessibilityLabel: String?
    ) {
        self.text = text
        
        self.textModel = DSTextModel(
            style: style,
            foregroundColor: color,
            accessibilityLabel: accessibilityLabel,
        )
    }
    
    /// Standard Initializer: Best for complex or custom text requirements.
    ///
    /// - Parameters:
    /// - text: The string content to be displayed.
    /// - textModel: The `DSTextModel` that encapsulates various text properties.
    ///
    public init(
        text: String,
        textModel: DSTextModel
    ) {
        self.text = text
        self.textModel = textModel
    }
    
    // MARK: - Body
    
    public var body: some View {
        Text(text)
            .styledBold(textModel.isBold)
            .font(textModel.style.font)
            .foregroundColor(textModel.foregroundColor)
            .multilineTextAlignment(textModel.alignment)
            .lineLimit(textModel.style.lineLimit)
            .truncationMode(textModel.truncateMode)
            .minimumScaleFactor(textModel.style.minScaleFactor ?? 1)
            .accessibilityLabel(textModel.accessibilityLabel ?? text)
            .accessibilityHint(textModel.accessibilityHint ?? "")
    }
}
