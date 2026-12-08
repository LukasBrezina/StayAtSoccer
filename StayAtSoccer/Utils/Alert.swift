//
//  Alert.swift
//  StayAtSoccer
//
//  Created by Lukas Brezina on 16.10.26.
//
import SwiftUI

struct AlertInfo {
    var title = "Error"
    var message: String
}

extension View {
    func infoAlert(_ info: Binding<AlertInfo?>) -> some View {
        alert(
            info.wrappedValue?.title ?? "",
            // .alert needs a Binding<Bool>, but we only have a Binding<AlertInfo?>,
            // so a custom Binding converts the optional into a Bool
            isPresented: Binding(
                // show the alert as soon as an AlertInfo is set (not nil)
                get: { info.wrappedValue != nil },
                // on dismiss (OK) SwiftUI sets false -> reset to nil,
                // so the next error can be shown again
                // $0 = first closure parameter, the new Bool value from SwiftUI
                set: { if !$0 { info.wrappedValue = nil } }
            )
        ) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(info.wrappedValue?.message ?? "")
        }
    }
}
