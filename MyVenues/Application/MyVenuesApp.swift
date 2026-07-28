//
//  MyVenuesApp.swift
//  MyVenues
//
//  Created by Usman on 03/02/2026.
//

import SwiftUI

@main
struct MyVenuesApp: App {
    @State private var theme = DSTheme()
    
    var body: some Scene {
        WindowGroup {
            VenuesHomeView(
                viewModel: DependencyContainer.makeVenuesViewModel()
            )
            .dsTheme(theme)
        }
    }
}
