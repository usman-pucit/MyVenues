//
//  String+Extension.swift
//  MyVenues
//
//  Created by Usman on 10/02/2026.
//

import Foundation


extension String {
    /// Localizes this string (treating it as a localization key and allowing for an optional comment)
    func localized(_ key: String, comment: String? = nil) -> String {
        NSLocalizedString(self, comment: comment ?? "")
    }
        
    /// Localizes this string (treating it as a localization key)
    var localized: String {
        NSLocalizedString(self, comment: "")
    }
}
