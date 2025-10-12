//
//  UtilMethods.swift
//  a2-s4092185-s4008144
//
//  Created by Jonathan Dummett on 9/10/2025.
//

import Foundation


/// For testing purposes, returns a fake booking.
func getTestBooking() -> Booking {
    var booking = Booking()
    booking.firstName = "Test"
    booking.lastName = "User"
    booking.email = "@test.com"
    booking.address = "123 some street"
    booking.postcode = "1234"
    booking.checkInDate = Date()
    booking.checkOutDate = Date().addingTimeInterval(60*60*24*7)
    booking.cardHolderName = booking.firstName
    booking.cardExpiryDate = "12/25"
    booking.cardCVV = "123"
    booking.cardNumber = "1234123412341234"
    booking.caravanPark = getTestCaravanPark()
    return booking
}

/// For testing purposes, returns a fake user details
func getTestUserDetails() -> UserDetails {
    return UserDetails(firstName: "Test", lastName: "User", email: "@.com", address: "address", postcode: "1234", cardHolderName: "test", cardNumber: "1234123412341234", cardExpiryDate: "12/25", cardCVV: "123")
}


/// Return a test caravan parks, this is mainly for previews that require a caravan park to function
func getTestCaravanPark() -> CaravanPark {
    var caravanPark = CaravanPark(
        name: "Test Caravan Park",
        contact: "Caravan Park Owner",
        lat: -33.8688, long: 151.2093,
        sites: 30,
        cost: 150,
        rating: 4.5)
    
    caravanPark.isDogFriendly = true
    caravanPark.hasTennisCourt = true
    caravanPark.hasBasketballCourt = true
    caravanPark.hasSwimmingPool = true
    
    caravanPark.hasEnsuites = true
    caravanPark.hasFreeWifi = true
    
    return caravanPark
}


/// Formats a `Date` object into a string with the format `dd/MM/yyyy`.
///
/// - Parameter date: The `Date` to format.
/// - Returns: A `String` representing the formatted date.
func formatDate(date: Date) -> String {
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "dd/MM/yyyy"
    return dateFormatter.string(from: date)
}
