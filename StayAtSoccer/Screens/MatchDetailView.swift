//
//  MatchDetail.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import SwiftUI

struct MatchDetailView: View {
    let id: String

    @State
    private var detail: MatchDetailModel?
    
    @State
    private var alert: AlertInfo?

    var body: some View {
        Group {
            if let match = detail?.match {
                ScrollView {
                    VStack(spacing: 12) {
                        Text(match.competition)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(
                            match.time.formatted(
                                date: .abbreviated,
                                time: .shortened
                            )
                        )
                        .font(.caption)

                        HStack {
                            NavigationLink {
                                TeamView(id: match.home.id)
                            } label: {
                                TeamWithIcon(
                                    name: match.home,
                                    logo: match.homeLogo
                                )
                            }
                            .buttonStyle(.plain)
                            
                            VStack {
                                Text(scoreText(match))
                                    .font(.largeTitle.bold())
                                Text(minuteText(match))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                if let h = match.homeHtScore, let a = match.awayHtScore {
                                    Text("HT \(h) - \(a)")
                                        .font(.caption2)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .frame(maxWidth: .infinity)

                            NavigationLink {
                                TeamView(id: match.away.id)
                            } label: {
                                TeamWithIcon(name: match.away,logo: match.awayLogo)
                            }
                            .buttonStyle(.plain)
                        }

                        Divider()

                        ForEach(Array(match.incidents.enumerated()),id: \.offset) { _, incident in
                            IncidentRow(incident: incident)
                        }
                    }
                    .padding()
                }
            } else {
                ProgressView()
            }
        }
        .onAppear {
            if detail == nil {
                loadDetail()
            }
        }
        .safeAreaInset(edge: .bottom) {
            Link("Data by SportScore", destination: URL(string: "https://sportscore.com/")!)
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(.bar)
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .infoAlert($alert)
    }
    
    func loadDetail() {
        APIClient.shared.getMatchById(id: id) { data, error in
            if let error {
                alert = AlertInfo(message: error.message)
            } else if let data {
                self.detail = data
            }
        }
    }
    
    private func scoreText(_ match: Match) -> String {
        if match.status == "upcoming" { return "-" }
        let home = match.homeScore ?? "-"
        let away = match.awayScore ?? "-"
        return "\(home) - \(away)"
    }

    private func minuteText(_ match: Match) -> String {
        if let minute = match.liveMinute { return "\(minute)'" }
        return match.statusText
    }

    private var title: String {
        guard let match = detail?.match else { return "" }
        return "\(match.home) vs \(match.away)"
    }
}

struct IncidentRow: View {
    let incident: Incident
    
    private var icon: String {
        switch incident.typeId {
            case 1: "⚽️"
            case 3: "🟨"
            case 4: "🟥"
            case 17: "⚽️🔴"
            case 9: "🔄"
            default: "•"
        }
    }
    
    private func guardName(_ value: String?) -> String {
        guard let value, !value.isEmpty else { return "N/A" }
        return value
    }

    private var text: String {
        if incident.isSub == true {
            return "↑ \(guardName(incident.playerIn))\n↓ \(guardName(incident.playerOut))"
        }
        return guardName(incident.player) + (incident.typeId == 17 ? " (OG)" : "")
    }
    
    var body: some View {
        HStack {
            Text(incident.side == "home" ? "\(text) \(icon)" : "")
                .frame(maxWidth: .infinity, alignment: .trailing)
            Text("\(incident.time)'")
                .foregroundStyle(.secondary)
                .frame(width: 40)
            Text(incident.side == "away" ? "\(icon) \(text)" : "")
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .font(.caption)
    }
}

extension String {
    var id: String { lowercased().replacingOccurrences(of: " ", with: "-") }
}
