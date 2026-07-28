//
//  NetworkMonitor+Mock.swift
//  MyVenuesTests
//
//  Created by Usman on 09/02/2026.
//

import Foundation
import Networking
@testable import MyVenues

@MainActor
final class MockNetworkMonitor: NetworkMonitorProtocol {
    var isReachable: Bool

    init(isReachable: Bool) {
        self.isReachable = isReachable
    }
}
