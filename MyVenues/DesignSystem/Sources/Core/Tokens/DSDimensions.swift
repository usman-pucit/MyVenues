//
//  DSDimensions.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import Foundation

/// `DSDimensions` is a struct that defines a set of standardized dimension values for use throughout the design system.
public struct DSDimensions: Sendable {
    /// base x 1
    public let xxs: CGFloat
    
    /// base x 2
    public let xs: CGFloat

    /// base x 3
    public let ssm: CGFloat
    
    /// base x 4
    public let sm: CGFloat
    
    /// base x 6
    public let md: CGFloat
    
    /// base x 8
    public let lg: CGFloat
    
    /// base x 10
    public let xl: CGFloat
    
    /// base x 12
    public let xxl: CGFloat

    /// Initializes a new instance of `DSDimensions` with the specified values.
    ///
    /// - Parameters:
    ///  - xxs: The value for the `xxs` dimension.
    ///  - xs: The value for the `xs` dimension.
    ///  - ssm: The value for the `ssm` dimension.
    ///  - sm: The value for the `sm` dimension.
    ///  - md: The value for the `md` dimension.
    ///  - lg: The value for the `lg` dimension.
    ///  - xl: The value for the `xl` dimension.
    ///  - xxl: The value for the `xxl` dimension.
    ///  / - Note: All parameters are required and should be provided when creating an instance of `DSDimensions`.
    ///  - Returns: A `DSDimensions` instance configured with the provided values.
    ///
    public init(
        xxs: CGFloat,
        xs: CGFloat,
        ssm: CGFloat,
        sm: CGFloat,
        md: CGFloat,
        lg: CGFloat,
        xl: CGFloat,
        xxl: CGFloat,
    ) {
        self.xxs = xxs
        self.xs = xs
        self.ssm = ssm
        self.sm = sm
        self.md = md
        self.lg = lg
        self.xl = xl
        self.xxl = xxl
    }
}

public extension DSDimensions {
    // Generates a `DSDimensions` instance based on multiples of a base unit.
    static func scaled(by base: CGFloat = 12) -> DSDimensions {
        DSDimensions(
            xxs: base, // 12
            xs: base * 2, // 24
            ssm: base * 3, // 36
            sm: base * 4, // 48
            md: base * 6, // 72
            lg: base * 8, // 96
            xl: base * 10, // 120
            xxl: base * 12, // 144
        )
    }
    
    static let `default` = DSDimensions.scaled(by: 12)
}
