//
//  TablesModel.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
struct StandingsModel: Decodable {
    let sport: String
    let competition: String
    let competitionLogo: String?
    let competitionSlug: String
    let tables: [TablesModel]
}

struct TablesModel: Decodable, Identifiable {
    let group: String
    let rows: [TableRow]
    var id: String { group }
}

struct TableRow: Decodable, Identifiable {
    let pos: Int
    let team: String
    let teamLogo: String?
    let teamSlug: String
    let teamUrl: String
    let p, w, d, l, gf, ga, gd, pts: Int
    let promoColor: String?
    let promoName: String?
    var id: String { teamSlug }
}
