//
//  DataForWidget.swift
//  a2-s4092185-s4008144
//
//  Created by Jonathan Dummett on 9/10/2025.
//

import Foundation
import WidgetKit

/// Syncs a `Booking` object to the shared App Group container for widget access.
///
/// This function encodes the `Booking` object to JSON and saves it to
/// `UserDefaults` using the App Group suite. It also triggers a widget timeline
/// reload to reflect any updates.
///
/// - Parameter booking: The `Booking` object to sync.
func syncBookingToAppGroup(booking: Booking) {
    let userDefaults = UserDefaults(suiteName: "group.com.zranqa.parkmate")

    WidgetCenter.shared.reloadAllTimelines()
    do {
        let encodedData = try JSONEncoder().encode(booking)
        userDefaults?.set(encodedData, forKey: "booking")
        userDefaults?.synchronize()
        print("Booking synced successfully!")
    } catch {
        print("Failed to encode booking: \(error)")
    }
}


/// Retrieves the saved `Booking` object from the shared App Group container.
///
/// This function attempts to read and decode the `Booking` data stored in
/// `UserDefaults` using the App Group suite. It returns the decoded `Booking`
/// if successful, or `nil` if the data is missing or decoding fails.
///
/// - Returns: A `Booking` object if one was successfully decoded, or `nil` otherwise.
func getBookingFromAppGroup() -> Booking? {
    let userDefaults = UserDefaults(suiteName: "group.com.zranqa.parkmate")

    if let data = userDefaults?.data(forKey: "booking") {
        do {
            let booking = try JSONDecoder().decode(Booking.self, from: data)
            return booking
        } catch {
            print("Failed to decode booking: \(error)")
            return nil
        }
    } else {
        print("No booking data found")
        return nil
    }
}

