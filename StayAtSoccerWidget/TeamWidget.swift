//
//  TeamWidget.swift
//  StayAtSoccerWidget
//
//  Created by Lukas Brezina on 01.12.26.
//
import SwiftUI
import WidgetKit

struct TeamWidget: Widget {
    var body: some WidgetConfiguration {
        // AppIntentConfiguration means that the user can configure the widget
        // opposite: StaticConfiguration (not configurable)
        AppIntentConfiguration(
            kind: "TeamWidget", // like an id
            intent: SelectTeamIntent.self, // what the user can select (the team)
            provider: Provider() // where to get data from
        ) { entry in
            TeamWidgetView(entry: entry) // how to show data
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Team")
        .description("Nächstes Spiel")
        .supportedFamilies([.systemSmall])
    }
}
