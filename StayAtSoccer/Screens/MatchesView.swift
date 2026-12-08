//
//  MatchesView.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import SwiftUI

struct MatchesView: View {

    // @State = state owned by this view, SwiftUI stores it outside the struct
    // (survives when the view is recreated) and redraws body on every change
    // private, because only this view should change it, other views get a $Binding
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
            // $ passes a Binding to the @State: DayPager / LeagueChips can change
            // date / league directly, which triggers onChange below and reloads the matches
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
                            description: Text(league.map { "\($0.title) spielt an diesem Tag nicht." } ?? "An diesem Tag finden keine Spiele statt.")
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
            // any filter change clears the old list and triggers a reload
            .onChange(of: date) {
                matches = nil
                loadMatches()
            }
            .onChange(of: league) {
                matches = nil
                loadMatches()
            }
        }
        .attributionFooter()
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
