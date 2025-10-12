//
//  RootView.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 24/8/2025.
//

import SwiftUI
import SwiftData

struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    
    @Query private var users: [UserDetails]
    
    @Binding var currentScreen: AppScreen
    @Binding var lastScreen: AppScreen
    
    var body: some View {
        ZStack {
            /// Switch statement to handle the screen switching
            switch currentScreen {
            case .login:
                LoginScreen(
                    onNavigate: { screen in currentScreen = screen }
                )
            case .home:
                HomeScreen(
                    onNavigate: { screen in currentScreen = screen },
                    onLastScreen: { screen in lastScreen = screen }
                )
            case .search:
                SearchScreen(
                    onNavigate: { screen in currentScreen = screen },
                    onLastScreen: { screen in lastScreen = screen }
                )
            case .account:
                AccountScreen(
                    onNavigate: { screen in currentScreen = screen }
                )
            case .myBookings:
                MyBookings(
                    onNavigate: { screen in currentScreen = screen }
                )
                
            case .bookingConfirmPark(let selectedPark, let selectedBooking):
                ConfirmParkBooking(
                    onNavigate: { screen in currentScreen = screen },
                    lastScreen: $lastScreen,
                    caravanPark: selectedPark,
                    booking: selectedBooking
                )
            case .bookingConfirmDetails(let selectedPark, let selectedBooking):
                ConfirmDetails(
                    onNavigate: { screen in currentScreen = screen },
                    caravanPark: selectedPark,
                    booking: selectedBooking
                )
            case .bookingConfirmAndPay(let selectedPark, let selectedBooking):
                ConfirmAndPay(
                    onNavigate: { screen in currentScreen = screen },
                    caravanPark: selectedPark,
                    booking: selectedBooking
                )
            }
        }
        .onAppear() {
            checkIfUserLoggedIn()
        }
    }
    
    func checkIfUserLoggedIn() {
        
        if users.first != nil {
            currentScreen = .home
        }
        
    }
}

struct PreviewRootWrapper: View {
    /// Just for the preview, have to have that binding AppScreen variable
    @State private var currentScreen: AppScreen = .login
    @State private var lastScreen: AppScreen = .login

    var body: some View {
        RootView(currentScreen: $currentScreen, lastScreen: $lastScreen)
        
    }
}

#Preview {
    PreviewRootWrapper()
    
}
