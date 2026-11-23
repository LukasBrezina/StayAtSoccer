//
//  Team.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//
import SwiftUI

struct TeamView: View {
    let id: String
    
    @State
    private var team: TeamModel?
    
    @State
    private var alert: AlertInfo?
    
    @State
    private var isLoading = false
    
    var body: some View {
         Group {
             if let team {
                 List {
                     Section {
                         HStack(spacing: 12) {
                             CachedAsyncImage(url: URL(string: team.team.logo)) { image in
                                 image.resizable().scaledToFit()
                             } placeholder: {
                                 ProgressView()
                             }
                             .frame(width: 50, height: 50)
                             
                             Text(team.team.name)
                                 .font(.title2.bold())
                         }
                     }
                     
                     Section("Matches") {
                         ForEach(team.matches, id: \.url) { match in
                                MatchRow(match: match)
                         }
                     }
                 }
             } else {
                 ProgressView()
             }
         }
         .navigationTitle(team?.team.name ?? "")
         .navigationBarTitleDisplayMode(.inline)
         .onAppear { loadTeam() }
         .safeAreaInset(edge: .bottom) {
             Link("Data by SportScore", destination: URL(string: "https://sportscore.com/")!)
                 .font(.caption)
                 .foregroundStyle(.secondary)
                 .frame(maxWidth: .infinity)
                 .padding(.vertical, 8)
                 .background(.bar)
         }
         .infoAlert($alert)
         
     }
     
     func loadTeam() {
         isLoading = true
         APIClient.shared.getTeamById(id: id) { data, error in
             isLoading = false
             if let error {
                 alert = AlertInfo(message: error.message)
             } else if let data {
                 self.team = data
             }
         }
     }
}
