//
//  TeamView.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import SwiftUI

struct TeamView: View {
    let id: String

    @State
    private var team: TeamModel?

    @State
    private var isLoading = true

    @State
    private var alert: AlertInfo?

    // next 10 matches (live or not started yet)
    private var nextMatches: [MatchesModel] {
        Array(MatchesModel.upcoming(team?.matches ?? []).prefix(10))
    }

    var body: some View {
        Group {
            if let team {
                List {
                    Section {
                        HStack(spacing: 12) {
                            // other layout needed than TeamWithIcon component
                            TeamLogo(logo: team.team.logo)
                                .frame(width: 50, height: 50)

                            Text(team.team.name)
                                .font(.title2.bold())
                        }
                    }

                    Section("Nächste Spiele") {
                        if nextMatches.isEmpty {
                            Text("Keine kommenden Spiele")
                                .foregroundStyle(.secondary)
                        }
                        ForEach(nextMatches, id: \.url) { match in
                            TeamMatchRow(match: match)
                        }
                    }
                }
            } else if isLoading {
                ProgressView()
            }
        }
        .navigationTitle(team?.team.name ?? "")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            if team == nil {
                loadTeam()
            }
        }
        .attributionFooter()
        .infoAlert($alert)
    }

    func loadTeam() {
        isLoading = true
        APIClient.shared.getTeamById(id: id) { data, error in
            isLoading = false
            if let error {
                alert = AlertInfo(message: error.message)
            } else if let data {
                self.team = data
            }
        }
    }
}

private struct TeamMatchRow: View {
    let match: MatchesModel

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("\(match.time.formatted(.dateTime.weekday(.abbreviated).day().month(.abbreviated))) · \(match.competition)")
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
            MatchRow(match: match)
        }
    }
}
