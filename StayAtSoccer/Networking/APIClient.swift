//
//  APIClient.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import Foundation

class APIClient {
    
    static let shared = APIClient()
    
    // shared decoder for all API responses
    private let decoder: JSONDecoder = {
        let d = JSONDecoder()
        // "home_logo" -> homeLogo, "status_text" -> statusText (API returns Snake Case, Swift requires Camel Case)
        d.keyDecodingStrategy = .convertFromSnakeCase
        // API sends ISO 8601 strings, this turns them into real Date values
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
    // @escaping -> the closure "outlives" this function. get() returns right after
    // dataTask.resume(), the completionHandler is only called later when the response
    // arrives, so Swift has to keep it in memory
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

    func getTeamById(id: String, completionHandler: @escaping (TeamModel?, NetworkingError?) -> Void) {
        get(teamUrl + id + "&limit=30", completionHandler: completionHandler)
    }

    func getStandings(league: Standings, completionHandler: @escaping (StandingsModel?, NetworkingError?) -> Void) {
        get(tableUrl + league.rawValue, completionHandler: completionHandler)
    }
}
