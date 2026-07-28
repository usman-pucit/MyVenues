//
//  DSSpacing.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import Foundation

/// `DSSpacing` defines a set of standardized spacing values for layout and design consistency across the application.`
public struct DSSpacing: Sendable {
    /// base x 1
    public let xxs: CGFloat
    
    /// base x 2
    public let xs: CGFloat
    
    /// base x 3
    public let sm: CGFloat
    
    /// base x 4
    public let md: CGFloat
    
    /// base x 5
    public let lg: CGFloat
    
    /// base x 6
    public let xl: CGFloat
    
    /// base x 7
    public var xxl: CGFloat

    /// Initializes a `DSSpacing` instance with specific values for each spacing level.
    /// - Parameters:
    ///  - xxs: Extra extra small spacing value.
    ///  - xs: Extra small spacing value.
    ///  - sm: Small spacing value.
    ///  - md: Medium spacing value.
    ///  - lg: Large spacing value.
    ///  - xl: Extra large spacing value.
    ///  - xxl: Extra extra large spacing value.
    ///  - Note: Typically, these values would be derived from a base unit to maintain consistency across the design system.
    ///
    public init(
        xxs: CGFloat,
        xs: CGFloat,
        sm: CGFloat,
        md: CGFloat,
        lg: CGFloat,
        xl: CGFloat,
        xxl: CGFloat,
    ) {
        self.xxs = xxs
        self.xs = xs
        self.sm = sm
        self.md = md
        self.lg = lg
        self.xl = xl
        self.xxl = xxl
    }
}

public extension DSSpacing {
    // Generates a `DSSpacing` instance based on multiples of a base unit.
    
    /// This method allows for easy scaling of spacing values by providing a base unit. For example, if the base unit is 4, the spacing values will be:
    /// - xxs: 4
    /// - xs: 8
    /// - sm: 12
    /// - md: 16
    /// - lg: 20
    /// - xl: 24
    /// - xxl: 28
    /// - Parameters:
    /// - base: The base unit for scaling the spacing values. Default is 4
    /// - Returns: A `DSSpacing` instance with spacing values scaled according to the provided base unit.
    ///
    static func scaled(by base: CGFloat = 4) -> DSSpacing {
        DSSpacing(
            xxs: base, // 4
            xs: base * 2, // 8
            sm: base * 3, // 12
            md: base * 4, // 16
            lg: base * 5, // 20
            xl: base * 6, // 24
            xxl: base * 7, // 28
        )
    }
    
    static let `default` = DSSpacing.scaled(by: 4)
}
