//
//  ParkMateWidgetBundle.swift
//  ParkMateWidget
//
//  Created by Jonathan Dummett on 9/10/2025.
//

import WidgetKit
import SwiftUI

@main
struct ParkMateWidgetBundle: WidgetBundle {
    var body: some Widget {
        ParkMateWidget()
        ParkMateWidgetControl()
        ParkMateWidgetLiveActivity()
    }
}
