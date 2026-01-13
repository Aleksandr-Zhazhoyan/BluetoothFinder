//
//  ContentView.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import SwiftUI

struct ContentView: View {

    @EnvironmentObject private var bluetooth: BluetoothManager
    @EnvironmentObject private var subscription: SubscriptionManager

    var body: some View {
        ScannerView(
            bluetooth: bluetooth,
            subscription: subscription
        )
    }
}

#Preview {
    ContentView()
}
