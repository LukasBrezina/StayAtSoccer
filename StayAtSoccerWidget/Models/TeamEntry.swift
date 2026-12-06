//
//  TeamEntry.swift
//  StayAtSoccerWidget
//
//  Created by Lukas Brezina on 01.12.26.
//
import Foundation
import WidgetKit

// TimelineEntry is a snapshot of the data at a specific point in time (therefore the date property is required)
struct TeamEntry: TimelineEntry {
    let date: Date
    let teamName: String
    let match: MatchesModel?
}
