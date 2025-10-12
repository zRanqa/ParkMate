//
//  CaravanParkAttributes.swift
//  a2-s4092185-s4008144
//
//  Created by Jonathan Dummett on 11/10/2025.
//

import SwiftUI

struct CaravanParkAttributes: View {
    let caravanPark: CaravanPark

    @State private var filters: [Filter] = []
    
    var body: some View {
        let attributes = getParkAttributes(caravanPark: caravanPark)
            
        LazyVStack() {
            ForEach( attributes, id: \.self) { attr in
                HStack {
                    /// Placeholder
                    if filters.isEmpty {
                        Text("")
                            .frame(width: 150, height: 15)
                            .background(Color.gray)
                        Spacer()
                    }
                    if let currFilter = findFilterWithSameName(name: attr, filters: filters) {
                        Image(systemName: currFilter.appleImage)
                        Text(currFilter.desc)
                        Spacer()
                    }
                    
                }
                .padding(.bottom, 3)
            }
        }
        .task {
            filters = await requestFilters()
        }
    }
    
    func findFilterWithSameName(name: String, filters: [Filter]) -> Filter? {
        for filter in filters {
            if filter.name == name {
                return filter
            }
        }
        return nil
    }
}

#Preview {
    CaravanParkAttributes(caravanPark: getTestCaravanPark())
}
