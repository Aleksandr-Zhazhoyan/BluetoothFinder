//
//  DeviceAliasStore.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import Foundation

@MainActor
final class DeviceAliasStore {

    private let key = "device.aliases"

    private var storage: [UUID: String] {
        get {
            guard
                let data = UserDefaults.standard.data(forKey: key),
                let decoded = try? JSONDecoder().decode([UUID: String].self, from: data)
            else { return [:] }
            return decoded
        }
        set {
            let data = try? JSONEncoder().encode(newValue)
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    func name(for id: UUID, fallback: String) -> String {
        storage[id] ?? fallback
    }

    func set(name: String, for id: UUID) {
        var map = storage
        map[id] = name
        storage = map
    }
}
