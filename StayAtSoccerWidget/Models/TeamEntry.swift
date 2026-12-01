//
//  TeamEntry.swift
//  StayAtSoccerWidget
//
//  Created by Lukas Brezina on 01.12.26.
//
import Foundation
import WidgetKit

struct TeamEntry: TimelineEntry {
    let date: Date
    let teamName: String
    let match: MatchesModel?
}
