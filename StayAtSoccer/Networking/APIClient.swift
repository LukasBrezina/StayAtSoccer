//
//  APIClient.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//

import Foundation

class APIClient {
    
    static let shared = APIClient();
    
    let decoder = JSONDecoder()
    
    private let matchesUrl: String = "https://sportscore.com/api/widget/matches/?sport=football&limit=10"
    
    // TODO: the path after widget/ can be retrieved from the API response from each match in matchesUrl = field "url" (navigate to detail screen of game)
    private let matchesDetailUrl: String = "https://sportscore.com/api/widget/football/match/saint-lucia-vs-bermuda/"
    
    // this option may be better, the last part is used to send a request to ?slug
    private let matchesDetailUrl2: String = "https://sportscore.com/api/widget/match?slug=saint-lucia-vs-bermuda"
    
    private let tableUrl: String = "https://sportscore.com/api/widget/standings/?sport=football&slug=bundesliga"
    
    // TODO: the slug should be dynamically passed to the function when clicking on a team in standing or a match
    private let teamUrl: String = "https://sportscore.com/api/widget/team/?sport=football&slug=barcelona&limit=10"
    
    private let session = URLSession(configuration: .default)
    
    
    func getMatches(completionHandler: @escaping (MatchesResponse?, String?) -> Void) {
        
        // TODO: make global
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        decoder.dateDecodingStrategy = .iso8601
        
        guard let url = URL(string: matchesUrl) else {
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        // TODO: implement error handling with alerts, as in exercises and return via completionHandler
        let dataTask = session.dataTask(with: request) { data, response, error in
            
            var matches: MatchesResponse?
            var errorMessage: String?
            
            if let error {
                errorMessage = error.localizedDescription
            } else if let data, let http = response as? HTTPURLResponse{
                if (200...299).contains(http.statusCode) {
                    do {
                        matches = try self.decoder.decode(MatchesResponse.self, from: data)
                    } catch {
                        errorMessage = "Decode Error"
                    }
                } else {
                    do {
                        errorMessage = "Error"
                    } catch {
                        errorMessage = "Unknown Error"
                    }
                }
            } else {
                errorMessage = "Everything wrong"
            }
            
            DispatchQueue.main.async {
                completionHandler(matches, errorMessage)
            }
        }
        
        dataTask.resume()
        
    }
}
