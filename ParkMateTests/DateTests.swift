//
//  DateTests.swift
//  ParkMateTests
//
//  Created by Jonathan Dummett on 11/10/2025.
//

import XCTest
@testable import ParkMate

class DateTests: XCTestCase {
    
    func getDateComponents() -> DateComponents {
        var dateComponents = DateComponents()
        dateComponents.year = 2025
        dateComponents.month = 12
        dateComponents.day = 25
        return dateComponents
    }
    
    
    func testFormatDate() {
        
        let calendar = Calendar.current
        let dateString = formatDate(date: calendar.date(from: getDateComponents()) ?? Date())
        
        XCTAssertEqual(dateString, "25/12/2025")
    }
    
}
