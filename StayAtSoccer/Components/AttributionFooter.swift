//
//  AttributionFooter.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 08.12.26.
//
import SwiftUI

// source attribution shown at the bottom of every screen
struct AttributionFooter: View {
    var body: some View {
        Link("Data by SportScore", destination: URL(string: "https://sportscore.com/")!)
            .font(.caption)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(.bar)
    }
}

extension View {
    func attributionFooter() -> some View {
        safeAreaInset(edge: .bottom) {
            AttributionFooter()
        }
    }
}
