//
//  ValidateInputTests.swift
//  a2-s4092185-s4008144Tests
//
//  Created by Jonathan Dummett on 11/10/2025.
//

import XCTest
@testable import ParkMate

class ValidateInputTests: XCTestCase {
    
    /// Imput Testing
    func testValidateInputEmpty() {
        let status = validateInput(input: "")
        XCTAssertEqual(status.isSuccess, false)
    }
    func testValidateInputWithInput() {
        let status = validateInput(input: "test")
        XCTAssertEqual(status.isSuccess, true)
    }
    
    
    /// Number Testing
    func testValidateNumber() {
        let status = validateInput(input:"a", validateInt: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    
    func testValidateNumberPass() {
        let status = validateInput(input:"1", validateInt: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    func testValidateBigNumber() {
        let status = validateInput(input:"999999999999999999", validateInt: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    
    /// Email Testing
    func testEmail() {
        let status = validateInput(input: "a", validateEmail: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    
    func testEmailPass() {
        let status = validateInput(input: "a@.com", validateEmail: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    
    
    /// Postcode Testing
    func testPostcode() {
        let status = validateInput(input: "1", validateInt: true, validatePostcode: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    
    func testPostcodeBoundary() {
        let status = validateInput(input: "1000", validateInt: true, validatePostcode: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    
    func testPostcodeBoundary2() {
        let status = validateInput(input: "9999", validateInt: true, validatePostcode: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    
    func testPostcodeFail() {
        let status = validateInput(input: "10000", validateInt: true, validatePostcode: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    
    /// Cardnumber Testing
    func testCardNumber() {
        let status = validateInput(input: "1", validateInt: true, validateCard: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    func testCardNumberBoundary() {
        let status = validateInput(input: "1000000000000000", validateInt: true, validateCard: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    func testCardNumberBoundary2() {
        let status = validateInput(input: "9999999999999999", validateInt: true, validateCard: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    func testCardNumberFail() {
        let status = validateInput(input: "10000000000000000", validateInt: true, validateCard: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    
    /// Card CVV
    func testCVV() {
        let status = validateInput(input: "1", validateInt: true, validateCVV: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    func testCVVBoundary() {
        let status = validateInput(input: "100", validateInt: true, validateCVV: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    func testCVVBoundary2() {
        let status = validateInput(input: "999", validateInt: true, validateCVV: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    func testCVVFail() {
        let status = validateInput(input: "1000", validateInt: true, validateCVV: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    
    /// Card Expiry Date
    func testCardExpiry() {
        let status = validateInput(input: "a", validateExpiry: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    
    func testCardExpiryWithoutSlash() {
        let status = validateInput(input: "AAAAA", validateExpiry: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    func testCardExpiryWithSlash() {
        let status = validateInput(input: "AA/AA", validateExpiry: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    func testCardExpiryInvalidNumbers() {
        let status = validateInput(input: "00/00", validateExpiry: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    func testcardExpiryInvalidNumbers2() {
        let status = validateInput(input: "13/13", validateExpiry: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    
    func testcardExpiryValidMInvalidY() {
        let status = validateInput(input: "10/13", validateExpiry: true)
        XCTAssertEqual(status.isSuccess, false)
    }
    
    func testcardExpiryValidDates() {
        let status = validateInput(input: "12/26", validateExpiry: true)
        XCTAssertEqual(status.isSuccess, true)
    }
    func testcardExpiryValidDates2() {
        let status = validateInput(input: "03/26", validateExpiry: true)
        XCTAssertEqual(status.isSuccess, true)
    }
}
