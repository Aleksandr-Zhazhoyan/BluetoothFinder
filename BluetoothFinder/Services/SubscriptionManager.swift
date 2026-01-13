//
//  SubscriptionManager.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import Foundation
import Combine

@MainActor
final class SubscriptionManager: ObservableObject {

    @Published var isPremium: Bool = false

    // Для тестов
    func enablePro() {
        isPremium = true
    }
}
