//
//  MatchDetailModel.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import Foundation

struct MatchDetailModel: Codable {
    let sport: String
    let match: Match
    let updated: Date
}

struct Match: Codable {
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
    let liveMinute: String?
    let incidents: [Incident]
    let homeHtScore: Int?
    let awayHtScore: Int?

    var isUpcoming: Bool { status == "upcoming" }
}

struct Incident: Codable {
    let time: Int
    let type: String
    let typeId: Int
    let side: String
    let player: String?
    let isGoal: Bool?
    let isSub: Bool?
    let isCard: Bool?
    let homeScore: Int?
    let awayScore: Int?
    let playerIn: String?
    let playerOut: String?
}
