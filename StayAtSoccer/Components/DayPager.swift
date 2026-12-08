//
//  DayPager.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 24.11.26.
//
import SwiftUI

struct DayPager: View {
    
    // @Binding = reference to a @State owned by MatchesView
    // writing date here changes the @State in MatchesView (single source of truth),
    // a plain let would only be a copy, an own @State would be a separate value
    @Binding
    var date: Date

    private let locale = Locale(identifier: "de_AT")

    private var title: String {
        let calendar = Calendar.current
        if calendar.isDateInToday(date) { return "Heute" }
        if calendar.isDateInYesterday(date) { return "Gestern" }
        if calendar.isDateInTomorrow(date) { return "Morgen" }
        return date.formatted(.dateTime.weekday(.wide).locale(locale))
    }

    private var subtitle: String {
        date.formatted(.dateTime.day(.twoDigits).month(.twoDigits).year().locale(locale))
    }

    var body: some View {
        HStack {
            Button {
                changeDay(by: -1)
            } label: {
                Image(systemName: "chevron.left")
                    .frame(width: 44, height: 32)
            }

            VStack(spacing: 0) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
            .frame(minWidth: 110)

            Button {
                changeDay(by: 1)
            } label: {
                Image(systemName: "chevron.right")
                    .frame(width: 44, height: 32)
            }
        }
        .frame(maxWidth: .infinity)
        .overlay(alignment: .trailing) {
            Button("Heute") {
                date = Calendar.current.startOfDay(for: .now)
            }
            .font(.subheadline)
            .disabled(Calendar.current.isDateInToday(date))
        }
    }

    private func changeDay(by days: Int) {
        if let newDate = Calendar.current.date(byAdding: .day, value: days, to: date) {
            date = newDate
        }
    }
}
