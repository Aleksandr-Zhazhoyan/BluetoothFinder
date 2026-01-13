//
//  SignalHeat.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import Foundation

struct SignalHeat {
    let delta: Int

    var progress: Double {
        let clamped = max(-30, min(delta, 30))
        return Double(clamped + 30) / 60.0
    }
}
