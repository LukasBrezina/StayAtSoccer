//
//  Provider.swift
//  StayAtSoccerWidget
//
//  Created by Lukas Brezina on 01.12.26.
//
import Foundation
import WidgetKit

// loads the data and tells iOS when to reload the widget
struct Provider: AppIntentTimelineProvider {

    func placeholder(in context: Context) -> TeamEntry {
        TeamEntry(date: .now, teamName: "Team", match: nil)
    }

    // preview in widget gallery
    func snapshot(for configuration: SelectTeamIntent, in context: Context) async -> TeamEntry {
        await loadEntry(for: configuration)
    }

    func timeline(for configuration: SelectTeamIntent, in context: Context) async -> Timeline<TeamEntry> {
        let entry = await loadEntry(for: configuration)
        let nextUpdate = Date.now.addingTimeInterval(30 * 60)
        return Timeline(entries: [entry], policy: .after(nextUpdate))
    }

    // load team via API used in App
    private func loadEntry(for configuration: SelectTeamIntent) async -> TeamEntry {
        let team = await WidgetAPI.team(slug: TeamOption.from(name: configuration.team).rawValue)

        let nextMatch = team?.matches
            .filter { $0.status == "live" || $0.time >= .now }
            .min { $0.time < $1.time }

        return TeamEntry(date: .now,
                         teamName: team?.team.name ?? "Mein Team",
                         match: nextMatch)
    }
}
