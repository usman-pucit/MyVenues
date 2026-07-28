//
//  DSRadius.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import Foundation

/// `DSRadius` defines a set of standardized corner radius values for UI components, allowing for consistent design across the application.
public struct DSRadius: Sendable {
    /// 0
    public let r: CGFloat
    
    /// base x 1
    public let r1: CGFloat
    
    /// base x 2
    public let r2: CGFloat
    
    /// base x 3
    public let r3: CGFloat
    
    /// base x 4
    public let r4: CGFloat
    
    /// base x 5
    public let r5: CGFloat
    
    /// base x 6
    public let r6: CGFloat
    
    public init(
        r: CGFloat,
        r1: CGFloat,
        r2: CGFloat,
        r3: CGFloat,
        r4: CGFloat,
        r5: CGFloat,
        r6: CGFloat,
    ) {
        self.r = r
        self.r1 = r1
        self.r2 = r2
        self.r3 = r3
        self.r4 = r4
        self.r5 = r5
        self.r6 = r6
    }
}

public extension DSRadius {
    /// Generates a `DSRadius` instance based on multiples of a base unit.
    static func scaled(by base: CGFloat = 4) -> DSRadius {
        DSRadius(
            r: 0,    // 0
            r1: base,  //  4
            r2: base * 2,   //  8
            r3: base * 3,   //  12
            r4: base * 4,   //  16
            r5: base * 5,   //  20
            r6: base * 6   //  24
        )
    }
    
    static let `default` = DSRadius.scaled(by: 4)
}
