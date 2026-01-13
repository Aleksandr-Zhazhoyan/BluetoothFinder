//
//  ScannerViewModel.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import Combine
import Foundation

@MainActor
final class ScannerViewModel: ObservableObject {

    // Output
    @Published var devices: [DiscoveredDevice] = []
    @Published var selectedDevice: DiscoveredDevice?
    @Published var lostDevice: DiscoveredDevice?

    // Dependencies
    private let bluetooth: BluetoothManager
    private let subscription: SubscriptionManager

    private let aliasStore = DeviceAliasStore()
    private let historyStore = DeviceHistoryStore()
    private let lossMonitor = SignalLossMonitor()

    private var cancellables = Set<AnyCancellable>()
    private let freeLimit = 3

    init(
        bluetooth: BluetoothManager,
        subscription: SubscriptionManager
    ) {
        self.bluetooth = bluetooth
        self.subscription = subscription

        bluetooth.$devices
            .sink { [weak self] incoming in
                self?.handle(incoming)
            }
            .store(in: &cancellables)
    }

    private func handle(_ incoming: [DiscoveredDevice]) {
        incoming.forEach {
            historyStore.append(deviceID: $0.id, rssi: $0.rssi)
            if lossMonitor.update(device: $0) {
                lostDevice = $0
            }
        }

        devices = subscription.isPremium
            ? incoming
            : Array(incoming.prefix(freeLimit))
    }

    // MARK: - API

    func displayName(for device: DiscoveredDevice) -> String {
        aliasStore.name(for: device.id, fallback: device.name)
    }

    func rename(device: DiscoveredDevice, to name: String) {
        aliasStore.set(name: name, for: device.id)
        objectWillChange.send()
    }

    func signalHeat(for device: DiscoveredDevice) -> SignalHeat? {
        guard subscription.isPremium else { return nil }
        let h = historyStore.history(for: device.id)
        guard h.count >= 2 else { return nil }
        return SignalHeat(delta: h.last!.rssi - h[h.count - 2].rssi)
    }

    func history(for device: DiscoveredDevice) -> [DeviceHistoryEntry]? {
        subscription.isPremium ? historyStore.history(for: device.id) : nil
    }
}
