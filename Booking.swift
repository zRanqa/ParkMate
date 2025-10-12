//
//  Booking.swift
//  a2-s4092185-s4008144
//
//  Created by Jonathan Dummett on 9/10/2025.
//


import Foundation


/// Booking struct to store a booking.
struct Booking: Identifiable, Codable {
    var id = UUID()
    
    var caravanPark: CaravanPark?
    
    var checkInDate: Date?
    var checkOutDate: Date?
    var firstName: String?
    var lastName: String?
    var email: String?
    var address: String?
    var postcode: String?
    
    var cardHolderName: String?
    var cardNumber: String?
    var cardExpiryDate: String?
    var cardCVV: String?
    
    /// updateBooking allows the system to update whichever attribute is inputted
    /// mutating func allows the function to access the structs details
    mutating func updateBooking(
        caravanPark: CaravanPark? = nil,
        checkInDate: Date? = nil,
        checkOutDate: Date? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        email: String? = nil,
        address: String? = nil,
        postalCode: String? = nil,
        cardHolderName: String? = nil,
        cardNumber: String? = nil,
        cardExpiryDate: String? = nil,
        cardCVV: String? = nil
    ) {
        // Update only the provided fields
        if let caravanPark = caravanPark {
            self.caravanPark = caravanPark
        }
        if let checkInDate = checkInDate {
            self.checkInDate = checkInDate
        }
        if let checkOutDate = checkOutDate {
            self.checkOutDate = checkOutDate
        }
        if let firstName = firstName {
            self.firstName = firstName
        }
        if let lastName = lastName {
            self.lastName = lastName
        }
        if let email = email {
            self.email = email
        }
        if let address = address {
            self.address = address
        }
        if let postalCode = postalCode {
            self.postcode = postalCode
        }
        if let cardHolderName = cardHolderName {
            self.cardHolderName = cardHolderName
        }
        if let cardNumber = cardNumber {
            self.cardNumber = cardNumber
        }
        if let cardExpiryDate = cardExpiryDate {
            self.cardExpiryDate = cardExpiryDate
        }
        if let cardCVV = cardCVV {
            self.cardCVV = cardCVV
        }
    }
    // BASICALLY a bunch of force unwrap function to get strings
    func getCaravanParkName() -> String {
        return caravanPark?.name ?? "Nil"
    }
    
    func getCaravanParkContact() -> String {
        return caravanPark?.contact ?? "Nil"
    }
    
    func getCheckInDate() -> Date {
        return checkInDate ?? Date()
    }
    
    func getCheckOutDate() -> Date {
        return checkOutDate ?? Date()
    }
    
    func getFirstName() -> String {
        return firstName ?? "Nil"
    }
    
    func getLastName() -> String {
        return lastName ?? "Nil"
    }
    
    func getEmail() -> String {
        return email ?? "Nil"
    }
    
    func getAddress() -> String {
        return address ?? "Nil"
    }
    
    func getPostcode() -> String {
        return postcode ?? "Nil"
    }
    
    func getCardHolderName() -> String {
        return cardHolderName ?? "Nil"
    }
    
    func getCardNumber() -> String {
        return cardNumber ?? "Nil"
    }
    
    func getCardExpiryDate() -> String {
        return cardExpiryDate ?? "Nil"
    }
    
    func getCardCVV() -> String {
        return cardCVV ?? "Nil"
    }
}
