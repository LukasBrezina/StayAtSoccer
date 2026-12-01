//
//  TeamWidgetView.swift
//  StayAtSoccerWidget
//
//  Created by Lukas Brezina on 01.12.26.
//
import SwiftUI
import WidgetKit

struct TeamWidgetView: View {
    let entry: TeamEntry

    var body: some View {
        if let match = entry.match {
            VStack(alignment: .leading, spacing: 4) {
                Text(entry.teamName).font(.caption).foregroundStyle(.secondary)
                Text(match.home).bold().lineLimit(1)
                Text(match.status == "live" ? "\(match.homeScore ?? "0") : \(match.awayScore ?? "0")" : "vs")
                    .font(.caption)
                Text(match.away).bold().lineLimit(1)
                Text(match.status == "live" ? "LIVE · \(match.statusText)" : match.time.formatted(.dateTime.weekday().hour().minute()))
                    .font(.caption2)
            }
        } else {
            VStack(spacing: 4) {
                Text(entry.teamName).font(.caption).bold()
                Text("No matches available.").font(.caption)
            }
            .multilineTextAlignment(.center)
        }
    }
}
