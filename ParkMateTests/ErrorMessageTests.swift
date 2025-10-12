//
//  ErrorMessageTests.swift
//  ParkMateTests
//
//  Created by Jonathan Dummett on 12/10/2025.
//

import XCTest
@testable import ParkMate

class ErrorMessageTests: XCTestCase {
    
    func testErrorMessage() {
        let errorMessages = addErrorMessage(message: "a", errorMessages: [])
        
        XCTAssertEqual(errorMessages, ["a"])
    }
    
    func testErrorMessage2() {
        var errorMessages = addErrorMessage(message: "a", errorMessages: [])
        errorMessages = addErrorMessage(message: "b", errorMessages: errorMessages)
        
        XCTAssertEqual(errorMessages, ["a", "b"])
    }
    func testErrorMessage3() {
        let errorMessages = addErrorMessage(message: "", errorMessages: [])
        
        XCTAssertEqual(errorMessages, [])
    }
    
    
    
}
