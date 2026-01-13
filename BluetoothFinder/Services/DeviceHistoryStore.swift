//
//  DeviceHistoryStore.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import Foundation

@MainActor
final class DeviceHistoryStore {

    private var history: [UUID: [DeviceHistoryEntry]] = [:]

    func append(deviceID: UUID, rssi: Int) {
        var list = history[deviceID] ?? []
        list.append(.init(timestamp: .now, rssi: rssi))
        history[deviceID] = Array(list.suffix(40))
    }

    func history(for deviceID: UUID) -> [DeviceHistoryEntry] {
        history[deviceID] ?? []
    }
}
