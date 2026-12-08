//
//  TablesView.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import SwiftUI

struct TablesView: View {
    var body: some View {
        List(APIClient.Standings.allCases, id: \.self) { league in
            NavigationLink {
                TableDetailView(league: league)
            } label: {
                Text("\(league.flag)  \(league.title)")
            }
        }
        .attributionFooter()
    }
}
