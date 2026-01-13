//
//  ScannerView.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import SwiftUI

struct ScannerView: View {

    @StateObject private var vm: ScannerViewModel

    init(
        bluetooth: BluetoothManager,
        subscription: SubscriptionManager
    ) {
        _vm = StateObject(
            wrappedValue: ScannerViewModel(
                bluetooth: bluetooth,
                subscription: subscription
            )
        )
    }

    var body: some View {
        List(vm.devices) { device in
            Button {
                vm.selectedDevice = device
            } label: {
                DeviceRowView(
                    name: vm.displayName(for: device),
                    rssi: device.rssi,
                    heat: vm.signalHeat(for: device)
                )
            }
        }
        .sheet(item: $vm.selectedDevice) {
            DeviceDetailView(device: $0, vm: vm)
        }
    }
}
