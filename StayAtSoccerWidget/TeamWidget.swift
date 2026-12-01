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
        AppIntentConfiguration(
            kind: "TeamWidget",
            intent: SelectTeamIntent.self,
            provider: Provider()
        ) { entry in
            TeamWidgetView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Team")
        .description("Next Game")
        .supportedFamilies([.systemSmall])
    }
}
