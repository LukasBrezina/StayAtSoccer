//
//  TableDetailView.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 16.10.26.
//
import SwiftUI

struct TableDetailView: View {
    let league: APIClient.Standings
    
    @State
    private var standings: StandingsModel?
    
    @State
    private var alert: AlertInfo?

    @State
    private var isLoading = true

    var body: some View {
        List {
            if let standings {
                ForEach(Array(standings.tables.enumerated()), id: \.offset) { _, table in
                    Section {
                        ForEach(table.rows) { row in
                            HStack(spacing: 0) {
                                Text("\(row.pos)")
                                    .frame(width: 24)
                                    .foregroundStyle(.secondary)
                                TeamLogo(logo: row.teamLogo)
                                    .frame(width: 24, height: 24)
                                .padding(.horizontal, 6)
                                Text(row.team).lineLimit(2)
                                Spacer()
                                Text("\(row.p)").frame(width: 26)
                                Text("\(row.w)").frame(width: 26)
                                Text("\(row.d)").frame(width: 26)
                                Text("\(row.l)").frame(width: 26)
                                Text(row.gd > 0 ? "+\(row.gd)" : "\(row.gd)")
                                    .frame(width: 36)
                                    .foregroundStyle(row.gd > 0 ? .green : row.gd < 0 ? .red : .primary)
                                Text("\(row.pts)").bold().frame(width: 30)
                            }
                            .font(.subheadline)
                            .monospacedDigit()
                        }
                    } header: {
                        HStack(spacing: 0) {
                            Text(table.group)
                            Spacer()
                            Text("Sp").frame(width: 26)
                            Text("S").frame(width: 26)
                            Text("U").frame(width: 26)
                            Text("N").frame(width: 26)
                            Text("TD").frame(width: 36)
                            Text("Pkt").frame(width: 30)
                        }
                    }
                }
            } else if isLoading {
                ProgressView()
            }
        }
        .navigationTitle(league.title)
        .onAppear {
            if standings == nil {
                loadStandings()
            }
        }
        .attributionFooter()
        .infoAlert($alert)
    }
    
    private func loadStandings() {
        isLoading = true
        APIClient.shared.getStandings(league: league) { result, error in
            isLoading = false
            if let error {
                alert = AlertInfo(message: error.message)
            } else {
                standings = result
            }
        }
    }
}
