//
//  CaravanParks.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 24/8/2025.
//

import Foundation
import GameplayKit


/// MARK: - Environment Configuration
///
/// >>> WHEN USING LINUX SERVER:
let initialUrl = "https://fakecaravanparks.xyz/caravan-parks"

/// >>> WHEN TESTING / RUNNING YOUR OWN INSTANCE OF THE API:
/// >>> (OR WHEN MY LINUX SERVER ISNT WORKING)
//let initialUrl = "http://127.0.0.1:5000/caravan-parks"


/// Requests a list of `CaravanPark` objects from a remote server, optionally filtered.
///
/// - Parameter filters: An array of `Filter` objects to apply as query parameters. Only filters with `isSelected == true` are included.
///
/// - Returns: An array of `CaravanPark` decoded from the server response. Returns an empty array if decoding fails or the request errors.
///
/// This function constructs a URL with query parameters based on the selected filters, performs an asynchronous network request,
/// and decodes the JSON response into an array of `CaravanPark` objects.
func requestCaravanParks(filters: [Filter]) async -> [CaravanPark] {
    
    var urlString = initialUrl

    /// If the url needs to filter, it will build a slightly different url
    /// EXAMPLE: /caravan-parks?isDogFriendly=true&hasEnsuites=true
    if !filters.isEmpty {
        urlString += "?"
        for filter in filters {
            if filter.isSelected {
                urlString += "\(filter.name)=true&"
            }
        }
        urlString.removeLast()
    }
    
    let url = URL(string: urlString)!
    let request = URLRequest(url: url)

    /// Decode the JSON data and turn it into a list of CaravanParks, initialise the other attributs randomly
    do {
        let (data, _) = try await URLSession.shared.data(for: request)
        let decodedData = try JSONDecoder().decode([CaravanPark].self, from: data)
        return decodedData
    } catch {
        print("Decoding error: \(error)")
        return []
    }
}

/// Fetches an array of `Filter` objects from the server.
///
/// - Returns: An array of `Filter` decoded from the server response. Returns an empty array if the request or decoding fails.
///
/// This function performs an asynchronous network request to retrieve filter data from the `"/filters"` endpoint and decodes the JSON response.
func requestFilters() async -> [Filter] {
    
    // EXAMPLE URL: /caravan-parks/filters
    let urlString = initialUrl + "/filters"
    let url = URL(string: urlString)!
    let request = URLRequest(url: url)
    
    do {
        let (data, _) = try await URLSession.shared.data(for: request)
        let decodedData = try JSONDecoder().decode([Filter].self, from: data)
        return decodedData
    } catch {
        print("Decoding error: \(error)")
        return []
    }
}

/// Checks whether a given `CaravanPark` exists within a list of caravan parks.
///
/// - Parameters:
///   - park: The `CaravanPark` to check for.
///   - caravanParks: The list of `CaravanPark` objects to search within.
/// - Returns: `true` if the park is found in the list (by matching the name), otherwise `false`.
func checkParkInParks(_ park: CaravanPark, caravanParks: [CaravanPark]) -> Bool {
    return caravanParks.contains(where: { $0.name == park.name })
}

/// Extracts the names of all boolean properties of a `CaravanPark` that are set to `true`.
///
/// - Parameter caravanPark: The `CaravanPark` instance to inspect.
/// - Returns: An array of `String` containing the names of all boolean properties on `caravanPark` that have a value of `true`.
func getParkAttributes(caravanPark: CaravanPark) -> [String] {
    let mirror = Mirror(reflecting: caravanPark)
    
    var returnList: [String] = []
    
    for (parkAttrName, parkBool) in mirror.children {
        if parkBool as? Bool == true {
            returnList.append(parkAttrName!)
        }
    }
    return returnList
}
