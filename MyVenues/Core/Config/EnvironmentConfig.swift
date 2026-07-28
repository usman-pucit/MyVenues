//
//  EnvironmentConfig.swift
//  MyVenues
//
//  Created by Usman on 04/02/2026.
//

import Foundation

enum EnvironmentConfig {
    private enum Keys {
        static let baseURL = "BASE_URL"
    }
    
    static var baseURL: String {
        guard let value = Bundle.main.object(forInfoDictionaryKey: Keys.baseURL) as? String else {
            fatalError("BASE_URL not found in Info.plist")
        }
        return value
    }
}
