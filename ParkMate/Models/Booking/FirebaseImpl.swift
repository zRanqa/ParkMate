//
//  FirebaseImpl.swift
//  a2-s4092185-s4008144
//
//  Created by Jonathan Dummett on 8/10/2025.
//

import Foundation
import FirebaseFirestore
import FirebaseAuth

/// Saves a `Booking` object to Firestore under the specified user's document.
///
/// This function encodes a `Booking` and saves it into the Firestore path:
/// `/users/{email}/bookings/{booking.id}` using the Firestore Codable API.
///
/// - Parameters:
///   - booking: The `Booking` object to be saved.
///   - email: The email address of the user, used as the Firestore document ID in the `users` collection.
func saveBooking(_ booking: Booking, email: String) {
    
    let db = Firestore.firestore()
    
    do {
        try db.collection("users")
            .document(email)
            .collection("bookings")
            .document(booking.id.uuidString)
            .setData(from: booking) { error in
                if let error = error {
                    print("Firestore write error: \(error.localizedDescription)")
                } else {
                    print("Booking saved successfully.")
                }
            }
    } catch {
        print("Encoding error")
    }
}

/// Loads all bookings for a specific user from Firestore.
///
/// This asynchronous function fetches all documents from the user's `bookings` subcollection
/// and decodes them into an array of `Booking` objects.
///
/// - Parameter email: The email of the user whose bookings should be loaded. Used as the document ID in the `users` collection.
/// - Returns: An array of `Booking` objects associated with the user.
/// - Throws: An error if the Firestore read or decoding fails.
func loadAllBookings(for email: String) async throws -> [Booking] {
    let db = Firestore.firestore()
    
    let snapshot = try await db.collection("users")
        .document(email)
        .collection("bookings")
        .getDocuments()

    let bookings = try snapshot.documents.map { document in
        try document.data(as: Booking.self)
    }

    return bookings
}

/// Saves user details to Firestore under the user's email document.
///
/// This asynchronous function encodes a `UserDetails` object into a `FirestoreUserDetails`
/// and writes it to Firestore at the path: `/users/{email}`.
///
/// - Parameter userDetails: A `UserDetails` instance to be saved.
/// - Throws: An error if encoding or the Firestore write fails.
func saveUserDetails(_ userDetails: UserDetails) async throws {
    
    let db = Firestore.firestore()
    let firestoreDetails = FirestoreUserDetails(from: userDetails)
    
    do {
        try db.collection("users")
            .document(userDetails.email)
            .setData(from: firestoreDetails) { error in
                if let error = error {
                    print("Firestore write error: \(error.localizedDescription)")
                } else {
                    print("UserDetails saved successfully.")
                }
            }
            
    } catch {
        print("Encoding error")
    }
}

/// Loads user details from Firestore for a given email.
///
/// - Parameter email: The user's email (used as the document ID).
/// - Returns: A `FirestoreUserDetails` instance if found, otherwise `nil`.
/// - Throws: An error if Firestore fetch or decoding fails.
func loadUserDetails(for email: String) async throws -> FirestoreUserDetails? {
    
    let db = Firestore.firestore()
    
    let snapshot = try await db.collection("users")
        .whereField("email", isEqualTo: email)
        .getDocuments()

    if snapshot.documents.isEmpty {
        return nil
    }
    
    let document = snapshot.documents[0]
    let firestoreDetails = try document.data(as: FirestoreUserDetails.self)
    return firestoreDetails

}

