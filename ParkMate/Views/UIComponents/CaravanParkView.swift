//
//  CaravanParkView.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 25/8/2025.
//

import SwiftUI

struct CaravanParkView: View {
    
    var onNavigate: (AppScreen) -> Void
    var onLastScreen: (AppScreen) -> Void
    var lastScreen: AppScreen
    
    var caravanPark: CaravanPark
    var name: String = "[name]"
    var contact: String = "[contact]"
    var lat: Double = 0
    var long: Double = 0
    var sites: Int = 0
    var cost: Int = 0
    
    /// Initial variables, onNavigate requires @escaping because it is a closure variable.
    init(caravanPark: CaravanPark, onNavigate: @escaping (AppScreen) -> Void, onLastScreen: @escaping (AppScreen) -> Void, lastScreen: AppScreen) {
        self.caravanPark = caravanPark
        self.name = caravanPark.name
        self.contact = caravanPark.contact
        self.lat = caravanPark.lat
        self.long = caravanPark.long
        self.sites = caravanPark.sites
        self.cost = caravanPark.cost
        self.onNavigate = onNavigate
        self.onLastScreen = onLastScreen
        self.lastScreen = lastScreen
    }
    
    var body: some View {
        Button(action: {
            /// The view is going to be a button that, when pressed, will send the user to the booking screen.
            onLastScreen(lastScreen)
            onNavigate(.bookingConfirmPark(caravanPark, Booking()))
        }) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text("\(name)")
                        .font(.headline.weight(.bold))
                        .foregroundColor(.white)
                    Text("$\(cost)/night · \(sites) Sites")
                        .font(.headline)
                        .foregroundColor(.white.opacity(1))
                    Text("\(contact)")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.8))
                }
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: 120, alignment: .leading)
            .background(Color.orange)
            .cornerRadius(12)
            .shadow(radius: 4)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CaravanParkView(caravanPark: getTestCaravanPark(), onNavigate: { _ in }, onLastScreen: { _ in }, lastScreen: .account)
}
