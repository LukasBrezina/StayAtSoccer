//
//  Standings.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 24.11.26.
//
import Foundation

extension APIClient {
    // top leagues, used for the tables tab and the league filter of the matches list
    enum Standings: String, CaseIterable {
        case at  = "austrian-bundesliga"
        case de  = "bundesliga"
        case eng = "english-premier-league"
        case esp = "spanish-la-liga"
        case ita = "italian-serie-a"
        case fr  = "french-ligue-1"
        case por = "portuguese-primeria-liga"
        case ned = "netherlands-eredivisie"
        case cl  = "uefa-champions-league"
        case el  = "uefa-europa-league"
        case ecl = "uefa-europa-conference-league"

        var title: String {
            switch self {
            case .at:  "Österreich Bundesliga"
            case .de:  "Bundesliga"
            case .eng: "Premier League"
            case .esp: "La Liga"
            case .ita: "Serie A"
            case .fr:  "Ligue 1"
            case .por: "Liga Portugal"
            case .ned: "Eredivisie"
            case .cl:  "Champions League"
            case .el:  "Europa League"
            case .ecl: "Conference League"
            }
        }

        var short: String {
            switch self {
            case .at:  "AT"
            case .de:  "DE"
            case .eng: "ENG"
            case .esp: "ESP"
            case .ita: "ITA"
            case .fr:  "FR"
            case .por: "POR"
            case .ned: "NED"
            case .cl:  "CL"
            case .el:  "EL"
            case .ecl: "ECL"
            }
        }

        var flag: String {
            switch self {
            case .at:  "🇦🇹"
            case .de:  "🇩🇪"
            case .eng: "🏴󠁧󠁢󠁥󠁮󠁧󠁿"
            case .esp: "🇪🇸"
            case .ita: "🇮🇹"
            case .fr:  "🇫🇷"
            case .por: "🇵🇹"
            case .ned: "🇳🇱"
            case .cl, .el, .ecl: "🇪🇺"
            }
        }
    }
}
