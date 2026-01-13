//
//  SignalLossMonitor.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import Foundation

@MainActor
final class SignalLossMonitor {

    private var lastSeen: [UUID: Date] = [:]
    private let timeout: TimeInterval = 8

    func update(device: DiscoveredDevice) -> Bool {
        defer { lastSeen[device.id] = .now }

        guard let last = lastSeen[device.id] else { return false }
        return Date().timeIntervalSince(last) > timeout
    }
}
