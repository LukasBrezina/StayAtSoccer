//
//  LeagueChips.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 24.11.26.
//
import SwiftUI

struct LeagueChips: View {
    
    // nil = all leagues
    // @Binding to MatchesView: tapping a chip changes the league there
    @Binding
    var selection: APIClient.Standings?

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 6) {
                ForEach(APIClient.Standings.allCases, id: \.self) { league in
                    let isSelected = selection == league
                    Button {
                        selection = isSelected ? nil : league
                    } label: {
                        Text("\(league.flag) \(league.short)")
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(isSelected ? Color.accentColor : Color(.secondarySystemFill), in: Capsule())
                            .foregroundStyle(isSelected ? .white : .primary)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(league.title)
                    .accessibilityAddTraits(isSelected ? .isSelected : [])
                }
            }
            .padding(.horizontal)
        }
    }
}
