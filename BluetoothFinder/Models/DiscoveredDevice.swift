//
//  DiscoveredDevice.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import Foundation

struct DiscoveredDevice: Identifiable, Hashable {
    let id: UUID
    let name: String
    let rssi: Int
    let lastSeen: Date
}
