//
//  Environment+Theme.swift
//  MyVenues
//
//  Created by Usman on 08/02/2026.
//

import SwiftUI

// MARK: - EnvironmentKey
private struct DSThemeKey: EnvironmentKey, Sendable {
    static let defaultValue: DSTheme = DSTheme.default
}

// MARK: - EnvironmentValues
public extension EnvironmentValues {
    @MainActor
    var dsTheme: DSTheme {
        get { self[DSThemeKey.self] }
        set { self[DSThemeKey.self] = newValue }
    }
}

// MARK: - View Modifier
public extension View {
    
    /// Sets the design system theme for this view and its child views.
    /// - Parameter theme: The `DSTheme` to apply to this view and its child views.
    /// - Returns: A view that applies the specified theme to this view and its child views.
    ///
    @MainActor
    func dsTheme(_ theme: DSTheme) -> some View {
        environment(\.dsTheme, theme)
    }
}
