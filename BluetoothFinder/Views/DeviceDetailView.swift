//
//  DeviceDetailView.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import SwiftUI

struct DeviceDetailView: View {

    let device: DiscoveredDevice
    let vm: ScannerViewModel

    @State private var alias = ""

    var body: some View {
        VStack(spacing: 16) {

            Text(vm.displayName(for: device))
                .font(.title2)

            if let history = vm.history(for: device) {
                ForEach(history.suffix(6)) {
                    Text("\($0.timestamp.formatted()) — \($0.rssi) dBm")
                        .font(.caption)
                }
            }

            TextField("Alias", text: $alias)
                .textFieldStyle(.roundedBorder)

            Button("Save") {
                vm.rename(device: device, to: alias)
            }

            Spacer()
        }
        .padding()
        .onAppear {
            alias = vm.displayName(for: device)
        }
    }
}
