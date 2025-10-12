//
//  Filters.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 26/8/2025.
//

import Foundation

/// The unique filter struct that holds each filter
struct Filter: Identifiable, Codable {
    let id = UUID()
    var isSelected: Bool = false
    var name: String
    var desc: String
    var appleImage: String
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        name = try container.decode(String.self, forKey: .name)
        desc = try container.decode(String.self, forKey: .desc)
        appleImage = try container.decode(String.self, forKey: .appleImage)
    }
    
    init(name: String, desc: String, appleImage: String) {
        self.name = name
        self.desc = desc
        self.appleImage = appleImage
    }
}
