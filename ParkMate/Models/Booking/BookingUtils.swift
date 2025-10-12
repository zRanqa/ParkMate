//
//  BookingUtils.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 30/8/2025.
//

import Foundation
import SwiftUI

/// Status struct that stores a bool and its respective message
struct Status {
    var isSuccess: Bool
    var message: String
}

/// Validates a user input string based on the specified validation flags.
///
/// This function checks whether the input is non-empty, and optionally validates it
/// as an integer, email, postcode, card number, expiry date, or CVV depending on the flags passed.
///
/// The validations include:
/// - **Empty Check**: Ensures input is not an empty string.
/// - **Expiry Date**: Checks for MM/YY format and future date.
/// - **Integer Check**: Confirms input can be converted to an integer.
/// - **Postcode**: Must be 4 digits (1000–9999).
/// - **Card Number**: Must be 16 digits.
/// - **CVV**: Must be 3 digits.
/// - **Email**: Must contain "@" and ".com".
///
/// - Parameters:
///   - input: The user input string to validate.
///   - validateInt: Pass `true` to validate the input as an integer.
///   - validateEmail: Pass `true` to validate the input as an email address.
///   - validatePostcode: Pass `true` to validate the input as a 4-digit postcode (requires `validateInt = true`).
///   - validateCard: Pass `true` to validate the input as a 16-digit credit card number (requires `validateInt = true`).
///   - validateExpiry: Pass `true` to validate the input as an expiry date in MM/YY format.
///   - validateCVV: Pass `true` to validate the input as a 3-digit CVV number (requires `validateInt = true`).
///
/// - Returns: A `Status` object containing a success flag and an error message if validation fails.
func validateInput(
    input: String,
    validateInt: Bool = false,
    validateEmail: Bool = false,
    validatePostcode: Bool = false,
    validateCard: Bool = false,
    validateExpiry: Bool = false,
    validateCVV: Bool = false
) -> Status {
    /// First check if the `input` has characters
    if input == "" {
        return Status(isSuccess: false, message:"All fields required to be filled out")
    }
    /// Then if valid expiry is needed to be checked
    if validateExpiry {
        /// Check the number of characters, Since the expiry must be in
        /// format `MM/YY`, the number of characters will need to be `5`
        if input.count != 5 {
            return Status(isSuccess: false, message:"Expiry date must be in the format MM/YY")
        }
        /// Check if the input contains a `/`
        if !input.contains("/") {
            return Status(isSuccess: false, message:"Expiry date must be in the format MM/YY")
        }
        /// Split the input into the month and year respectively
        let month = input.split(separator: "/")[0]
        let year = input.split(separator: "/")[1]
        /// And check if the month and year are both integers
        guard let monthInt = Int(month), let yearInt = Int(year) else {
            return Status(isSuccess: false, message:"Expiry date must be in the format MM/YY")
        }
        let currYear = 25 /// Hard coding these because its just a demo
        let currMonth = 9
        /// Check if the month is not `1`-`12`
        if monthInt < 1 || monthInt > 12 {
            return Status(isSuccess: false, message:"Expiry date month must be between 1 and 12")
        }
        /// check if the month is before currMonth, and the year is the exact same
        /// i.e `10/25`, `09/25` would fail, however `10/25`, `09/26` will pass
        if monthInt < currMonth && yearInt == currYear {
            return Status(isSuccess: false, message:"Expiry date must be in the future")
        }
        /// check if the year is before the currYear
        if yearInt < currYear {
            return Status(isSuccess: false, message:"Expiry date must be in the future")
        }
    }
    
    /// If valid Integer needs to be checked
    if validateInt {
        /// Try and turn the input into an int
        guard let intVar = Int(input) else {
            return Status(isSuccess: false, message:"Input must be an number")
        }
        /// If valid postcode needs to be checked
        if validatePostcode {
            /// check if the postcode is `4` digits
            if intVar < 1000 || intVar > 9999 {
                return Status(isSuccess: false, message:"Postcode must be 4 digits")
            }
        }
        /// if valid card number needs to be checked
        if validateCard {
            /// check if the input is `16` digits
            if intVar < 1000000000000000 || intVar > 9999999999999999 {
                return Status(isSuccess: false, message:"Card number must be 16 digits")
            }
        }
        /// if valid CCV needs to be checked
        if validateCVV {
            /// check if the input is `3` digits
            if intVar < 100 || intVar > 999 {
                return Status(isSuccess: false, message:"CVV must be 3 digits")
            }
        }
    }
    /// if valid email address has to be checked
    if validateEmail {
        /// check if the input contains an `@` symbol
        if !input.contains("@") {
            return Status(isSuccess: false, message:"Email must contain @")
        }
        /// and `.com`
        if !input.contains(".com") {
            return Status(isSuccess: false, message:"Email must contain .com")
        }
    }
    
    return Status(isSuccess: true, message: "")
}


/// Converts a numerical rating into an array of star image names representing the visual rating.
///
/// This function generates up to 5 star image types (`star.fill`, `star.leadinghalf.filled`, or `star`)
/// based on the given decimal `rating`.
///
/// For example, a `rating` of `3.5` will return:
/// `["star.fill", "star.fill", "star.fill", "star.leadinghalf.filled", "star"]`
///
/// - Parameter rating: The rating value between 0 and 5.
/// - Returns: An array of `String` values representing SF Symbols for full, half, and empty stars.
func getStarImageTypes(rating: Double) -> [String] {
    /// copy the input rating to make it mutatable
    var currRating = rating
    
    var stars: [String] = []
    for _ in 0...4 {
        
        
        if currRating >= 1 {
            stars.append("star.fill")
            currRating -= 1
        }
        else if currRating > 0 {
            stars.append("star.leadinghalf.filled")
            currRating -= 1
        }
        else {
            stars.append("star")
        }
    }
    return stars
}

/// Returns a  view representing a star rating as Images based on the given double value.
///
/// This function converts a numerical rating (e.g., 3.5) into a horizontal row of star icons (`Image` views)
/// using system symbols. It visually represents the rating using:
/// - `star.fill` for full stars
/// - `star.leadinghalf.filled` for half stars
/// - `star` for empty stars
///
/// Each star is styled with an orange foreground color and a white glow shadow.
///
/// - Parameter rating: A `Double` value between 0 and 5 representing the rating.
/// - Returns: A `View` (`HStack`) containing the styled star icons.
func getStars(rating: Double) -> some View {
    
    let stars: [String] = getStarImageTypes(rating: rating)
    
    // Convert the list of Images to a HStack and return it
    return HStack {
        ForEach(0..<stars.count, id: \.self) { index in
            Image(systemName: stars[index])
                .foregroundStyle(.orange)
                .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
                .padding(.trailing, -5)
        }
    }
}

/// Adds a non-empty error message to a list of error messages.
///
/// This utility function checks if the given `message` is not an empty string.
/// If it isn't, the message is appended to the provided `errorMessages` array and the new array is returned.
///
/// - Parameters:
///   - message: The error message to add.
///   - errorMessages: The existing list of error messages.
/// - Returns: A new array containing the original messages and the new one, if added.
func addErrorMessage(message: String, errorMessages: [String]) -> [String] {
    var newMessages = errorMessages
    if !(message == "") {
        newMessages.append(message)
    }
    return newMessages
}
