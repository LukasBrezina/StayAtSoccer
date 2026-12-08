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
    
    // formats the date the way the API expects it
    private let dayFormatter: DateFormatter = {
        let f = DateFormatter()
        f.calendar = Calendar(identifier: .gregorian)
        f.locale = Locale(identifier: "en_US_POSIX")
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()

    // limit 200 (max): otherwise only the first matches of busy days are returned
    private let fixturesUrl = "https://sportscore.com/api/v1/fixtures/?sport=football&limit=200"
    private let matchesDetailUrl = "https://sportscore.com/api/v1/match/?sport=football&slug="
    private let teamUrl = "https://sportscore.com/api/v1/team/?sport=football&slug="
    private let tableUrl = "https://sportscore.com/api/v1/standings/?sport=football&competition="

    private let session = URLSession(configuration: .default)

    // generic GET request used by all API calls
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
                    networkError = .httpError(statusCode: http.statusCode,
                                              message:HTTPURLResponse.localizedString(forStatusCode: http.statusCode))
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

    func getMatches(
        date: Date,
        competition: String? = nil,
        completionHandler: @escaping (MatchesResponse?, NetworkingError?) -> Void
    ) {
        var url = fixturesUrl + "&date=\(dayFormatter.string(from: date))"
        if let competition {
            url += "&competition=\(competition)"
        }
        get(url, completionHandler: completionHandler)
    }

    func getMatchById(id: String, completionHandler: @escaping (MatchDetailModel?, NetworkingError?) -> Void) {
        get(matchesDetailUrl + id, completionHandler: completionHandler)
    }

    // limit 30 (max): default is 10, which are mostly upcoming matches and hardly any results
    func getTeamById(id: String, completionHandler: @escaping (TeamModel?, NetworkingError?) -> Void) {
        get(teamUrl + id + "&limit=30", completionHandler: completionHandler)
    }

    func getStandings(league: Standings, completionHandler: @escaping (StandingsModel?, NetworkingError?) -> Void) {
        get(tableUrl + league.rawValue, completionHandler: completionHandler)
    }
}
