//
//  Tables.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import SwiftUI

struct TablesView: View {
    var body: some View {
        List(APIClient.Standings.allCases, id: \.self) { league in
            NavigationLink(league.title) {
                TableDetailView(league: league)
            }
        }
        .safeAreaInset(edge: .bottom) {
            Link("Data by SportScore", destination: URL(string: "https://sportscore.com/")!)
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(.bar)
        }
    }
}
