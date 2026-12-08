//
//  ContentView.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 29.09.26.
//

import SwiftUI

struct ContentView: View {
    
    @State
    private var tab = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                Text("StayAtSoccer")
                    .font(.title)
                    .bold()
                
                Picker("", selection: $tab.animation()) {
                    Text("Spiele").tag(0)
                    Text("Tabellen").tag(1)
                }
                .pickerStyle(.segmented)
                .padding()

                TabView(selection: $tab) {
                    MatchesView().tag(0)
                    TablesView().tag(1)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
            }
            .navigationTitle("StayAtSoccer")
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}
