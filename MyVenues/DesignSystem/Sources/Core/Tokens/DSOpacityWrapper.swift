//
//  DSOpacityWrapper.swift
//  MyVenues
//
//  Created by Usman on 10/02/2026.
//

import SwiftUI

/// A wrapper around a `Color` that provides multiple opacity levels for consistent usage.
public struct DSOpacityWrapper: Sendable {
    private let base: Color
    
    /// Initializes a new instance of `DSOpacityWrapper` with the provided base color.
    /// - Parameters:
    ///   - base: The base `Color` to wrap and provide opacity variations for.
    ///
    public init(base: Color) {
        self.base = base
    }
    
    /// 100% opacity
    public var full: Color { base }
    
    /// 75% opacity
    public var heavy: Color { base.opacity(0.75) }
    
    /// 50% opacity
    public var medium: Color { base.opacity(0.5) }
    
    /// 20% opacity
    public var light: Color { base.opacity(0.25) }
    
    /// 10% opacity
    public var ultraThin: Color { base.opacity(0.12) }
}
