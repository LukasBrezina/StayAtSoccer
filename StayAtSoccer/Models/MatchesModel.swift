//
//  MatchesModel.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import Foundation

struct MatchesResponse: Codable {
    let sport: String
    let count: Int
    let matches: [MatchesModel]
    let date: String?
}

struct MatchesModel: Codable {
    let home: String
    let away: String
    let homeLogo: String
    let awayLogo: String
    let homeScore: String?
    let awayScore: String?
    let status: String
    let statusText: String
    let time: Date
    let competition: String
    let competitionLogo: String
    let url: String

    var isLive: Bool { status == "live" }
    var isUpcoming: Bool { status == "upcoming" }
    
    static func upcoming(_ matches: [MatchesModel]) -> [MatchesModel] {
        matches
            .filter { $0.isLive || ($0.isUpcoming && $0.time >= .now) }
            .sorted { $0.time < $1.time }
    }
}

// slug for the match detail API, not unique for matches between the same two teams
extension MatchesModel {
    var id: String { url.split(separator: "/").suffix(2).first.map(String.init) ?? ""}
}
