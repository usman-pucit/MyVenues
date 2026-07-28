//
//  Normalizable.swift
//  MyVenues
//
//  Created by Usman on 04/02/2026.
//

import Foundation

protocol Normalizable {
    associatedtype Output
    
    func normalize() -> Output
}
