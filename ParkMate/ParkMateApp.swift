//
//  a1_s4092185_s4008144App.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 23/8/2025.
//

import SwiftUI
import FirebaseCore

// Screen enum that allows the system to switch between screens
enum AppScreen {
    case login
    case home
    case search
    case account
    case myBookings
    case bookingConfirmPark(CaravanPark, Booking)
    case bookingConfirmDetails(CaravanPark, Booking)
    case bookingConfirmAndPay(CaravanPark, Booking)
}


class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}


@main
struct ParkMateApp: App {
    
    @State private var currentScreen: AppScreen = .login
    @State private var lastScreen: AppScreen = .home
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    var body: some Scene {
        /// The screen switching mechanic
        WindowGroup {
            RootView(currentScreen: $currentScreen, lastScreen: $lastScreen)
                .modelContainer(for: UserDetails.self)
            
        }
    }
}
