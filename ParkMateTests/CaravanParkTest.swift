//
//  CaravanParkTest.swift
//  ParkMateTests
//
//  Created by Jonathan Dummett on 12/10/2025.
//

import XCTest
@testable import ParkMate

class CaravanParkTest: XCTestCase {
    
    var dogFriendly = Filter(name: "isDogFriendly", desc: "", appleImage: "")
    var hasBasketballCourt = Filter(name: "hasBasketballCourt", desc: "", appleImage: "")
 
    /// API Requests
    func testReqParks() {
        Task {
            let caravanParks = await requestCaravanParks(filters: [])
            
            XCTAssertTrue(caravanParks is [CaravanPark], "Expected result to be an array of CaravanPark")
        }
    }
    
    func testFilteredParks() {
        Task {
            let caravanParks = await requestCaravanParks(filters: [dogFriendly])
            
            for caravanPark in caravanParks {
                XCTAssertTrue(caravanPark.isDogFriendly)
            }
        }
    }
    
    func testMultipleFilteredParks() {
        Task {
            let caravanParks = await requestCaravanParks(filters: [dogFriendly, hasBasketballCourt])
            
            for caravanPark in caravanParks {
                XCTAssertTrue(caravanPark.isDogFriendly)
                XCTAssertTrue(caravanPark.hasBasketballCourt)
            }
        }
    }
    
    /// Park in Parks function
    func testParkInParks() {
        Task {
            let caravanParks = await requestCaravanParks(filters: [])
            if caravanParks.isEmpty {
                XCTFail("No Parks Found")
                return
            }
            let park1 = caravanParks.first!
            let parkInParks = checkParkInParks(park1, caravanParks: caravanParks)
            XCTAssertTrue(parkInParks)
            
        }
    }
    
    /// Park attributes
    func testParkAttributes() {
        Task {
            let caravanParks = await requestCaravanParks(filters: [])
            if caravanParks.isEmpty {
                XCTFail("No Parks Found")
                return
            }
            var park1 = caravanParks.first!
            park1.hasBasketballCourt = false
            park1.hasEnsuites = false
            park1.isDogFriendly = false
            park1.hasFreeWifi = false
            park1.hasSwimmingPool = false
            park1.hasTennisCourt = false
            
            park1.isDogFriendly = true
            
            let parkAttr = getParkAttributes(caravanPark: park1)
            XCTAssertEqual(parkAttr, ["isDogFriendly"])
        }
    }
    
    func testTwoParkAttributes() {
        Task {
            let caravanParks = await requestCaravanParks(filters: [])
            if caravanParks.isEmpty {
                XCTFail("No Parks Found")
                return
            }
            var park1 = caravanParks.first!
            park1.hasBasketballCourt = false
            park1.hasEnsuites = false
            park1.isDogFriendly = false
            park1.hasFreeWifi = false
            park1.hasSwimmingPool = false
            park1.hasTennisCourt = false
            
            park1.isDogFriendly = true
            park1.hasFreeWifi = true
            
            let parkAttr = getParkAttributes(caravanPark: park1)
            XCTAssertEqual(parkAttr, ["isDogFriendly", "hasFreeWifi"])
        }
    }
    
    func testNoParkAttributes() {
        Task {
            let caravanParks = await requestCaravanParks(filters: [])
            if caravanParks.isEmpty {
                XCTFail("No Parks Found")
                return
            }
            var park1 = caravanParks.first!
            park1.hasBasketballCourt = false
            park1.hasEnsuites = false
            park1.isDogFriendly = false
            park1.hasFreeWifi = false
            park1.hasSwimmingPool = false
            park1.hasTennisCourt = false
            
            let parkAttr = getParkAttributes(caravanPark: park1)
            XCTAssertEqual(parkAttr, [])
        }
    }
}
