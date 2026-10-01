//
//  TeamModel.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
struct TeamModel: Decodable {
    let sport: String
    let team: Team
    let count: Int
    let matches: [MatchesModel]
}

struct Team: Decodable {
    let name: String
    let logo: String
    let slug: String
    let url: String
}
