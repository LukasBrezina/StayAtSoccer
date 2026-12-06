//
//  MatchesView.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import SwiftUI

struct MatchesView: View {
    
    @State
    private var matches: [MatchesModel]?
    
    @State
    private var alert: AlertInfo?
    
    @State
    private var isLoading = false

    @State
    private var date = Calendar.current.startOfDay(for: .now)

    // selected league (same as in the tables tab), nil = all matches
    @State
    private var league: APIClient.Standings?

    // group matches by competition/league
    private var groups: [(league: String, matches: [MatchesModel])] {
        Dictionary(grouping: matches ?? [], by: \.competition)
            .map { (league: $0.key, matches: $0.value.sorted { $0.time < $1.time }) }
            .sorted { $0.league < $1.league }
    }

    var body: some View {
        VStack(spacing: 0) {
            DayPager(date: $date)
                .padding(.horizontal, 8)

            LeagueChips(selection: $league)
                .padding(.vertical, 6)

            List {
                if let matches {
                    if matches.isEmpty {
                        ContentUnavailableView(
                            "Keine Spiele",
                            systemImage: "sportscourt",
                            description: Text(league.map { "\($0.title) spielt an diesem Tag nicht." }
                                              ?? "An diesem Tag finden keine Spiele statt.")
                        )
                    }
                    ForEach(groups, id: \.league) { group in
                        Section(group.league) {
                            ForEach(group.matches, id: \.url) { match in
                                NavigationLink {
                                    MatchDetailView(match: match)
                                } label: {
                                    MatchRow(match: match)
                                }
                            }
                        }
                    }
                } else if isLoading {
                    ProgressView()
                }
            }
            .onAppear { loadMatches() }
            // any filter change triggers a reload
            .onChange(of: date) { loadMatches() }
            .onChange(of: league) { loadMatches() }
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
        .infoAlert($alert)
    }

    func loadMatches() {
        isLoading = true
        let requestedDate = date
        let requestedLeague = league
        APIClient.shared.getMatches(date: date, competition: league?.rawValue) { data, error in
            // ignore late responses for a day/league that is not shown anymore
            guard requestedDate == date, requestedLeague == league else { return }
            isLoading = false
            if let error {
                alert = AlertInfo(message: error.message)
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
            TeamLogo(logo: logo)
                .frame(width: 40, height: 40)

            Text(name)
                .font(.caption)
                .multilineTextAlignment(.center)
        }
        .frame(width: 90)
    }
}
