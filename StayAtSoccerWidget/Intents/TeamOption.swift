//
//  TeamOption.swift
//  StayAtSoccerWidget
//
//  Created by Lukas Brezina on 01.12.26.
//
import Foundation

enum TeamOption: String, CaseIterable {
    case rapidWien = "sk-rapid-wien"
    case salzburg = "red-bull-salzburg"
    case sturmGraz = "sturm-graz"
    case lask = "lask-linz"
    case bayern = "fc-bayern-munich"
    case dortmund = "borussia-dortmund"
    case leverkusen = "bayer-04-leverkusen"
    case stuttgart = "vfb-stuttgart"
    case arsenal = "arsenal"
    case manCity = "manchester-city"
    case liverpool = "liverpool"
    case realMadrid = "real-madrid"
    case barcelona = "fc-barcelona"
    case atletico = "atletico-madrid"
    case inter = "inter-milan"
    case milan = "ac-milan"
    case roma = "as-roma"
    case psg = "paris-saint-germain"
    case marseille = "marseille"

    var name: String {
        switch self {
        case .rapidWien: "SK Rapid Wien"
        case .salzburg: "Red Bull Salzburg"
        case .sturmGraz: "Sturm Graz"
        case .lask: "LASK Linz"
        case .bayern: "FC Bayern München"
        case .dortmund: "Borussia Dortmund"
        case .leverkusen: "Bayer 04 Leverkusen"
        case .stuttgart: "VfB Stuttgart"
        case .arsenal: "Arsenal"
        case .manCity: "Manchester City"
        case .liverpool: "Liverpool"
        case .realMadrid: "Real Madrid"
        case .barcelona: "FC Barcelona"
        case .atletico: "Atlético Madrid"
        case .inter: "Inter Mailand"
        case .milan: "AC Mailand"
        case .roma: "AS Rom"
        case .psg: "Paris Saint-Germain"
        case .marseille: "Olympique Marseille"
        }
    }

    static func from(name: String?) -> TeamOption {
        allCases.first { $0.name == name } ?? .rapidWien
    }
}
