//
//  MatchRow.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 08.12.26.
//
import SwiftUI

// one match: home team, time or score with status, away team
// used in MatchesView and TeamView
struct MatchRow: View {
    let match: MatchesModel

    var body: some View {
        
        HStack {
            TeamWithIcon(name: match.home, logo: match.homeLogo)

            VStack {
                if match.isUpcoming {
                    Text(match.time.formatted(date: .omitted, time: .shortened))
                        .font(.title3.bold())
                } else {
                    Text("\(match.homeScore ?? "-") - \(match.awayScore ?? "-")")
                        .font(.title3.bold())
                }
                Text(match.statusText)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)

            TeamWithIcon(name: match.away, logo: match.awayLogo)
        }
    
    }
}
