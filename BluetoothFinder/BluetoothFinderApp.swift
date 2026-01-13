//
//  BluetoothFinderApp.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import SwiftUI

@main
struct BluetoothFinderApp: App {

    @StateObject private var bluetooth = BluetoothManager()
    @StateObject private var subscription = SubscriptionManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(bluetooth)
                .environmentObject(subscription)
        }
    }
}
