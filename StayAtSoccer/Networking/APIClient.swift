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
    
    private let matchesUrl: String = "https://sportscore.com/api/widget/matches/?sport=football&limit=50"
    private let matchesDetailUrl: String = "https://sportscore.com/api/widget/match?slug="
    private let teamUrl: String = "https://sportscore.com/api/widget/team/?sport=football&slug="
    
    // TODO: implement table screen
    private let tableUrl: String = "https://sportscore.com/api/widget/standings/?sport=football&slug=bundesliga"
    
    private let session = URLSession(configuration: .default)
    
    // TODO: extract REST call and error handling to separate function (duplicated code)
    // TODO: slug is not perfect id
    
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
    
    func getMatchById(id: String, completionHandler: @escaping (MatchDetailModel?, String?) -> Void) {
        
        // TODO: make global
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        decoder.dateDecodingStrategy = .iso8601
        
        guard let url = URL(string: matchesDetailUrl + id) else {
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        // TODO: implement error handling with alerts, as in exercises and return via completionHandler
        let dataTask = session.dataTask(with: request) { data, response, error in
            
            var matchDetail: MatchDetailModel?
            var errorMessage: String?
            
            if let error {
                errorMessage = error.localizedDescription
            } else if let data, let http = response as? HTTPURLResponse{
                if (200...299).contains(http.statusCode) {
                    do {
                        matchDetail = try self.decoder.decode(MatchDetailModel.self, from: data)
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
                completionHandler(matchDetail, errorMessage)
            }
        }
        
        dataTask.resume()
        
    }
    
    func getTeamById(id: String, completionHandler: @escaping (TeamModel?, String?) -> Void) {
        
        // TODO: make global
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        decoder.dateDecodingStrategy = .iso8601
        
        guard let url = URL(string: teamUrl + id) else {
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        // TODO: implement error handling with alerts, as in exercises and return via completionHandler
        let dataTask = session.dataTask(with: request) { data, response, error in
            
            var team: TeamModel?
            var errorMessage: String?
            
            if let error {
                errorMessage = error.localizedDescription
            } else if let data, let http = response as? HTTPURLResponse{
                if (200...299).contains(http.statusCode) {
                    do {
                        team = try self.decoder.decode(TeamModel.self, from: data)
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
                completionHandler(team, errorMessage)
            }
        }
        
        dataTask.resume()
        
    }
}
