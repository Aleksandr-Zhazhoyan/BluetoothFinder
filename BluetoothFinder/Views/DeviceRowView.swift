//
//  DeviceRowView.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import SwiftUI

struct DeviceRowView: View {

    let name: String
    let rssi: Int
    let heat: SignalHeat?

    var body: some View {
        VStack(alignment: .leading) {
            Text(name)
            Text("\(rssi) dBm")
                .font(.caption)
                .foregroundStyle(.secondary)

            if let heat {
                HotColdView(progress: heat.progress)
            }
        }
    }
}
