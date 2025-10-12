//
//  SharedData.swift
//  a2-s4092185-s4008144
//
//  Created by Jonathan Dummett on 9/10/2025.
//

import Foundation
import SwiftData

/// The struct used for Autofilling the user details when they start a booking
@Model class UserDetails: Identifiable {
    var id: UUID
    
    var firstName: String
    var lastName: String
    var email: String
    var address: String
    var postcode: String
    
    var cardHolderName: String
    var cardNumber: String
    var cardExpiryDate: String
    var cardCVV: String
    
    init(
        id: UUID = UUID(),
        firstName: String = "",
        lastName: String = "",
        email: String = "",
        address: String = "",
        postcode: String = "",
        cardHolderName: String = "",
        cardNumber: String = "",
        cardExpiryDate: String = "",
        cardCVV: String = ""
    ) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.address = address
        self.postcode = postcode
        self.cardHolderName = cardHolderName
        self.cardNumber = cardNumber
        self.cardExpiryDate = cardExpiryDate
        self.cardCVV = cardCVV
    }
    
    init(from firestoreDetails: FirestoreUserDetails) {
        self.id = firestoreDetails.id
        self.firstName = firestoreDetails.firstName
        self.lastName = firestoreDetails.lastName
        self.email = firestoreDetails.email
        self.address = firestoreDetails.address
        self.postcode = firestoreDetails.postcode
        self.cardHolderName = firestoreDetails.cardHolderName
        self.cardNumber = firestoreDetails.cardNumber
        self.cardExpiryDate = firestoreDetails.cardExpiryDate
        self.cardCVV = firestoreDetails.cardCVV
    }
}

/// The struct used to store details in the firebase firestore database
struct FirestoreUserDetails: Codable, Identifiable {
    var id: UUID
    var firstName: String
    var lastName: String
    var email: String
    var address: String
    var postcode: String
    var cardHolderName: String
    var cardNumber: String
    var cardExpiryDate: String
    var cardCVV: String

    init(from userDetails: UserDetails) {
        self.id = userDetails.id
        self.firstName = userDetails.firstName
        self.lastName = userDetails.lastName
        self.email = userDetails.email
        self.address = userDetails.address
        self.postcode = userDetails.postcode
        self.cardHolderName = userDetails.cardHolderName
        self.cardNumber = userDetails.cardNumber
        self.cardExpiryDate = userDetails.cardExpiryDate
        self.cardCVV = userDetails.cardCVV
    }
}
