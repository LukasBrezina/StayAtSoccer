//
//  Matches.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import SwiftUI

struct MatchesView: View {
    
    @State
    private var matches: [MatchesModel]?
    
    // group matches by competition/league
    private var groups: [(league: String, matches: [MatchesModel])] {
        Dictionary(grouping: matches ?? [], by: \.competition)
            .map { (league: $0.key, matches: $0.value) }
            .sorted { $0.league < $1.league }
    }

    var body: some View {
        NavigationStack {
            VStack {
                Text("StayAtSoccer")
                    .font(.title)
                    .bold()
                
                Spacer()
                
                List {
                    ForEach(groups, id: \.league) { group in
                        Section(group.league) {
                            ForEach(group.matches, id: \.url) { match in
                                NavigationLink {
                                    MatchDetailView(id: match.id)
                                } label: {
                                    MatchRow(match: match)
                                }
                            }
                        }
                    }
                }
                .onAppear { loadMatches() }
            }
            .safeAreaInset(edge: .bottom) {
                Link("Data by SportScore", destination: URL(string: "https://sportscore.com/")!)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(.bar)
            }
            .navigationTitle("StayAtSoccer")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.hidden, for: .navigationBar)
        }
    }
    
    func loadMatches() {
        APIClient.shared.getMatches { data, error in
            if let error {
                print(error)
            } else if let data {
                self.matches = data.matches
            }
        }
    }

}

struct MatchRow: View {
    let match: MatchesModel

    var body: some View {
        
        HStack {
            TeamWithIcon(name: match.home, logo: match.homeLogo)

            VStack {
                if match.status == "upcoming" {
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

struct TeamWithIcon: View {
    let name: String
    let logo: String

    var body: some View {
        VStack {
            AsyncImage(url: URL(string: logo)) { image in
                image.resizable().scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 40, height: 40)

            Text(name)
                .font(.caption)
                .multilineTextAlignment(.center)
        }
        .frame(width: 90)
    }
}
