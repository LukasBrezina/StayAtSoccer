//
//  MatchDetailView.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import SwiftUI

struct MatchDetailView: View {
    
    let match: MatchesModel // tapped match

    @State
    private var detail: Match?

    @State
    private var isLoading = true

    @State
    private var alert: AlertInfo?

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text(match.competition)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(match.time.formatted(date: .abbreviated, time: .shortened))
                    .font(.caption)

                HStack {
                    NavigationLink {
                        TeamView(id: match.home.id)
                    } label: {
                        TeamWithIcon(name: match.home, logo: match.homeLogo)
                    }
                    .buttonStyle(.plain)

                    VStack {
                        Text(scoreText)
                            .font(.largeTitle.bold())
                        Text(minuteText)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        if let h = detail?.homeHtScore, let a = detail?.awayHtScore {
                            Text("HT \(h) - \(a)")
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .frame(maxWidth: .infinity)

                    NavigationLink {
                        TeamView(id: match.away.id)
                    } label: {
                        TeamWithIcon(name: match.away, logo: match.awayLogo)
                    }
                    .buttonStyle(.plain)
                }

                Divider()

                if let detail {
                    ForEach(Array(detail.incidents.enumerated()), id: \.offset) { _, incident in
                        IncidentRow(incident: incident)
                    }
                } else if isLoading {
                    ProgressView()
                } else if match.status != "upcoming" {
                    Text("Für dieses Spiel gibt es keine Details.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding()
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
        .navigationTitle("\(match.home) vs \(match.away)")
        .navigationBarTitleDisplayMode(.inline)
        .infoAlert($alert)
    }

    func loadDetail() {
        isLoading = true
        APIClient.shared.getMatchById(id: match.id) { data, error in
            isLoading = false
            if let error {
                alert = AlertInfo(message: error.message)
            } else if let data, data.match.url == match.url {
                // the API only finds matches by "home-vs-away" slug, which is the same for every
                // match between these two teams. If it returns a different match, its details are not shown.
                detail = data.match
            }
        }
    }

    private var scoreText: String {
        let status = detail?.status ?? match.status
        if status == "upcoming" { return "-" }
        let home = detail?.homeScore ?? match.homeScore ?? "-"
        let away = detail?.awayScore ?? match.awayScore ?? "-"
        return "\(home) - \(away)"
    }

    private var minuteText: String {
        if let minute = detail?.liveMinute { return "\(minute)'" }
        return detail?.statusText ?? match.statusText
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
    // team slug from the team name, same rules as the API uses
    var id: String {
        folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "en_US_POSIX"))
            .lowercased()
            .filter { $0.isLetter || $0.isNumber || $0 == " " || $0 == "-" || $0 == "_" }
            .split(whereSeparator: { $0 == " " || $0 == "-" })
            .joined(separator: "-")
    }
}
