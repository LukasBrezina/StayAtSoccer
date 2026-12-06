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
}

// slug for the match detail API, not unique for matches between the same two teams
extension MatchesModel {
    var id: String { url.split(separator: "/").suffix(2).first.map(String.init) ?? ""}
}
