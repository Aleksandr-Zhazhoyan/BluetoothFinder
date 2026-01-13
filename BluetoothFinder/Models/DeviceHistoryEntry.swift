//
//  DeviceHistoryEntry.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import Foundation

struct DeviceHistoryEntry: Identifiable {
    let id = UUID()
    let timestamp: Date
    let rssi: Int
}
