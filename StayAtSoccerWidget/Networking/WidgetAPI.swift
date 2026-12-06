//
//  WidgetAPI.swift
//  StayAtSoccerWidget
//
//  Created by Lukas Brezina on 01.12.26.
//
import Foundation

// wrapper around APIClient so the widget can use async/await
enum WidgetAPI {

    static func team(slug: String) async -> TeamModel? {
        await withCheckedContinuation { continuation in
            APIClient.shared.getTeamById(id: slug) { data, _ in
                continuation.resume(returning: data)
            }
        }
    }
}
