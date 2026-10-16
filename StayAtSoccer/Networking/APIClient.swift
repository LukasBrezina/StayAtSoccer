//
//  APIClient.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import Foundation

class APIClient {
    
    static let shared = APIClient()
    
    private let decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.keyDecodingStrategy = .convertFromSnakeCase
        d.dateDecodingStrategy = .iso8601
        return d
    }()
    
    private let matchesUrl = "https://sportscore.com/api/widget/matches/?sport=football&limit=50"
    private let matchesDetailUrl = "https://sportscore.com/api/widget/match?slug="
    private let teamUrl = "https://sportscore.com/api/widget/team/?sport=football&slug="
    private let tableUrl = "https://sportscore.com/api/widget/standings/?sport=football&slug="

    enum Standings: String, CaseIterable {
        case at  = "austrian-bundesliga"
        case de  = "bundesliga"
        case cl  = "uefa-champions-league"
        case el  = "uefa-europa-league"
        case ecl = "uefa-europa-conference-league"
        case fr  = "french-ligue-1"

        var title: String {
            switch self {
            case .at:  "Österreich Bundesliga"
            case .de:  "Bundesliga"
            case .cl:  "Champions League"
            case .el:  "Europa League"
            case .ecl: "Conference League"
            case .fr:  "Ligue 1"
            }
        }
    }
    
    private let session = URLSession(configuration: .default)
    
    // TODO: slug is not perfect id

    // generic get request call used by all api calls
    private func get<T: Decodable>(_ urlString: String, completionHandler: @escaping (T?, NetworkingError?) -> Void) {
        
        guard let url = URL(string: urlString) else {
            DispatchQueue.main.async { completionHandler(nil, .invalidApiUrl) }
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        let dataTask = session.dataTask(with: request) { data, response, error in
            
            var result: T?
            var networkError: NetworkingError?
            
            if let error {
                networkError = .noNetworkConnection(error.localizedDescription)
            } else if let data, let http = response as? HTTPURLResponse {
                if (200...299).contains(http.statusCode) {
                    do {
                        result = try self.decoder.decode(T.self, from: data)
                    } catch {
                        networkError = .serializationError
                    }
                } else {
                    networkError = .httpError(statusCode: http.statusCode, message: error?.localizedDescription)
                }
            } else {
                networkError = .unexpectedError("No data or response")
            }
            
            DispatchQueue.main.async {
                completionHandler(result, networkError)
            }
        }
        dataTask.resume()
    }

    func getMatches(completionHandler: @escaping (MatchesResponse?, NetworkingError?) -> Void) {
        get(matchesUrl, completionHandler: completionHandler)
    }

    func getMatchById(id: String, completionHandler: @escaping (MatchDetailModel?, NetworkingError?) -> Void) {
        print("here1")
        get(matchesDetailUrl + id, completionHandler: completionHandler)
    }

    func getTeamById(id: String, completionHandler: @escaping (TeamModel?, NetworkingError?) -> Void) {
        get(teamUrl + id, completionHandler: completionHandler)
    }

    func getStandings(league: Standings, completionHandler: @escaping (StandingsModel?, NetworkingError?) -> Void) {
        get(tableUrl + league.rawValue, completionHandler: completionHandler)
    }
}
