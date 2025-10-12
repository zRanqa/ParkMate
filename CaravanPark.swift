//
//  CaravanPark.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 24/8/2025.
//

import Foundation
import GameplayKit


/// Caravan park struct/object
/// The "Codable" allows for the caravan park to be intialised from json decoders
struct CaravanPark: Codable {
    var name: String
    var contact: String
    var long: Double
    var lat: Double
    
    var sites: Int = 0
    var cost: Int = 0
    var rating: Double = 0.0
    
    var hasFreeWifi: Bool = false
    
    var hasEnsuites: Bool = false
    
    var isDogFriendly: Bool = false
    var hasBasketballCourt: Bool = false
    var hasTennisCourt: Bool = false
    var hasSwimmingPool: Bool = false
    
    /// Constructor function with the provided decoder
    /// This will decode from the api call and initialise the Caravan Park
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        name = try container.decode(String.self, forKey: .name)
        contact = try container.decode(String.self, forKey: .contact)
        long = try container.decode(Double.self, forKey: .long)
        lat = try container.decode(Double.self, forKey: .lat)
        
        sites = try container.decodeIfPresent(Int.self, forKey: .sites) ?? 0
        cost = try container.decodeIfPresent(Int.self, forKey: .cost) ?? 0
        rating = try container.decodeIfPresent(Double.self, forKey: .rating) ?? 0.0
        
        hasFreeWifi = try container.decodeIfPresent(Bool.self, forKey: .hasFreeWifi) ?? false
        hasEnsuites = try container.decodeIfPresent(Bool.self, forKey: .hasEnsuites) ?? false
        
        isDogFriendly = try container.decodeIfPresent(Bool.self, forKey: .isDogFriendly) ?? false
        hasBasketballCourt = try container.decodeIfPresent(Bool.self, forKey: .hasBasketballCourt) ?? false
        hasTennisCourt = try container.decodeIfPresent(Bool.self, forKey: .hasTennisCourt) ?? false
        hasSwimmingPool = try container.decodeIfPresent(Bool.self, forKey: .hasSwimmingPool) ?? false
        
        
    }
    
    /// Constructor function which initialises all of the other attributes based on input variables.
    init(name: String, contact: String, lat: Double, long: Double, sites: Int, cost: Int = 0, rating: Double) {
        self.name = name
        self.contact = contact
        self.lat = lat
        self.long = long
        self.sites = sites
        self.cost = cost
        self.rating = rating
    }
}
