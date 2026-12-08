//
//  TeamWithIcon.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 08.12.26.
//
import SwiftUI

// team logo with the name below, used in MatchRow and MatchDetailView
struct TeamWithIcon: View {
    let name: String
    let logo: String

    var body: some View {
        VStack {
            TeamLogo(logo: logo)
                .frame(width: 40, height: 40)

            Text(name)
                .font(.caption)
                .multilineTextAlignment(.center)
        }
        .frame(width: 90)
    }
}
