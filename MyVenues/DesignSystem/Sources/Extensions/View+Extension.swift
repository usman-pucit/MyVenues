//
//  View+Extension.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import SwiftUI

/// ## Example
/// ```swift
/// Text("Hello")
///     .styledBold(true)
/// ```
extension Text {
    
    /// - Parameters:
    ///  - isBold: A Boolean value that determines whether the text should be bold.
    ///  - Returns: A styled `Text` view based on the provided parameters.
    ///
    @ViewBuilder
    func styledBold(_ isBold: Bool) -> some View {
        if isBold {
            self.bold()
        } else {
            self
        }
    }
}

/// ## Example
///
/// ```swift
/// Rectangle()
///    .frame(width: 200, height: 100)
///    .shimmer(phase: 0.5)
///    ```
///
///   Creates a shimmering effect by overlaying a moving gradient on the view.
///
extension View {
    /// - Parameters:
    /// - phase: A `CGFloat` value that controls the position of the shimmer effect
    ///
    func shimmer(phase: CGFloat) -> some View {
        overlay(
            LinearGradient(
                colors: [
                    Color.white.opacity(0.0),
                    Color.white.opacity(0.28),
                    Color.white.opacity(0.0)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .rotationEffect(.degrees(20))
            .offset(x: phase * 220 - 110)
            .blendMode(.screen)
            .clipped()
        )
    }
}
