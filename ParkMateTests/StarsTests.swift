//
//  DateTests.swift
//  ParkMateTests
//
//  Created by Jonathan Dummett on 11/10/2025.
//

import XCTest
@testable import ParkMate

class StarsTests: XCTestCase {
    
    let full = "star.fill"
    let half = "star.leadinghalf.filled"
    let empty = "star"
    
    /// Normal
    func testStars() {
        
        let stars: [String] = getStarImageTypes(rating: 4.2)
        
        XCTAssertEqual(stars, [full, full, full, full, half])
        
    }
    
    /// Boundary
    func testStars2() {
        
        let stars: [String] = getStarImageTypes(rating: 0.5)
        
        XCTAssertEqual(stars, [half, empty, empty, empty, empty])
    }
    
    /// Boundary
    func testStars3() {
        
        let stars: [String] = getStarImageTypes(rating: 0.9)
        
        XCTAssertEqual(stars, [half, empty, empty, empty, empty])
    }
    
    /// Boundary
    func testStars4() {
        
        let stars: [String] = getStarImageTypes(rating: 1)
        
        XCTAssertEqual(stars, [full, empty, empty, empty, empty])
    }
    
    /// Boundary
    func testStars5() {
        
        let stars: [String] = getStarImageTypes(rating: 5)
        
        XCTAssertEqual(stars, [full, full, full, full, full])
    }
    
    /// Boundary
    func testStars6() {
        
        let stars: [String] = getStarImageTypes(rating: 6)
        
        XCTAssertEqual(stars, [full, full, full, full, full])
    }
}
