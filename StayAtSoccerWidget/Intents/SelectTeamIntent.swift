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
    static var title: LocalizedStringResource = "Select Team"

    @Parameter(title: "Team", optionsProvider: TeamOptionsProvider())
    var team: String?
}

// provides fixed list of team names for the selection
struct TeamOptionsProvider: DynamicOptionsProvider {
    func results() async throws -> [String] {
        TeamOption.allCases.map(\.name)
    }
}
