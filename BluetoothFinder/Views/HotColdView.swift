//
//  HotColdView.swift
//  BluetoothFinder
//
//  Created by Aleksandr Zhazhoyan on 23.12.2025.
//

import SwiftUI

struct HotColdView: View {

    let progress: Double

    var body: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(
                LinearGradient(
                    colors: [.blue, .cyan, .yellow, .red],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .overlay(alignment: .leading) {
                Rectangle()
                    .fill(.black.opacity(0.35))
                    .scaleEffect(x: 1 - progress, anchor: .leading)
            }
            .frame(height: 22)
    }
}
