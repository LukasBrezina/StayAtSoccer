//
//  SelectTeamIntent.swift
//  StayAtSoccerWidget
//
//  Created by Lukas Brezina on 01.12.26.
//
import AppIntents
import WidgetKit

// defines what can be configured on the widget (team list)
struct SelectTeamIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource = "Team auswählen"

    // properties with @Parameter are configurable within the widget
    // optionsProvider delivers selectable options
    // saved per widget instance, so multiple widgets can show different teams
    @Parameter(title: "Team", optionsProvider: TeamOptionsProvider())
    var team: String?
}

// provides a fixed list of team names to choose from
struct TeamOptionsProvider: DynamicOptionsProvider {
    func results() async throws -> [String] {
        TeamOption.allCases.map(\.name)
    }
}
