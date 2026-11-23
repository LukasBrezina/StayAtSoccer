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
    private var errorMessage: String?
    
    @State
    private var alert: AlertInfo?
    
    @State
    private var isLoading = false

    var body: some View {
        List {
            if let standings {
                ForEach(standings.tables) { table in
                    Section {
                        ForEach(table.rows) { row in
                            HStack(spacing: 0) {
                                Text("\(row.pos)")
                                    .frame(width: 24)
                                    .foregroundStyle(.secondary)
                                CachedAsyncImage(url: URL(string: row.teamLogo ?? "")) {
                                    $0.resizable().scaledToFit()
                                } placeholder: {
                                    Color.clear
                                }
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
            } else {
                ProgressView()
            }
        }
        .navigationTitle(league.title)
        .onAppear { loadStandings() }
        .safeAreaInset(edge: .bottom) {
            Link("Data by SportScore", destination: URL(string: "https://sportscore.com/")!)
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(.bar)
        }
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
