//
//  TeamLogo.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 24.11.26.
//
import SwiftUI

struct TeamLogo: View {
    let logo: String?

    var body: some View {
        if let logo, !logo.isEmpty, let url = URL(string: logo) {
            CachedAsyncImage(url: url) { image in
                image.resizable().scaledToFit()
            } placeholder: {
                ProgressView()
            }
        } else {
            Image(systemName: "shield")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.secondary)
                .padding(4)
        }
    }
}
