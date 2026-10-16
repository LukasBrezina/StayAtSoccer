//
//  NetworkingError.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 15.10.26.
//
enum NetworkingError: Error {
    case invalidApiUrl
    case noNetworkConnection(String)
    case serializationError
    case httpError(statusCode: Int, message: String?)
    case unexpectedError(String)
    
    var message: String {
        switch self {
        case .invalidApiUrl: "Invalid API URL"
        case .noNetworkConnection(let text): "No Network Connection: \(text)"
        case .serializationError: "Serialization Error"
        case .httpError(let code, let message): "Request failed (status \(code)): \(message ?? "unknown")"
        case .unexpectedError(let text): "Unexpected Error: \(text)"
        }
    }
}
