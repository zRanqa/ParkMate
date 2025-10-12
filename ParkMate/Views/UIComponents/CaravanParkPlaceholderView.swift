//
//  CaravanParkView.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 25/8/2025.
//

import SwiftUI

struct CaravanParkPlaceholderView: View {
    
    var maxWidth: CGFloat = 200
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text("")
                    .frame(maxWidth: 150, maxHeight: 30, alignment: .leading)
                    .background(Color(red: 1, green: 0.47, blue:0, opacity: 0.8))
                Text("")
                    .frame(maxWidth: 100, maxHeight: 20, alignment: .leading)
                    .background(Color(red: 1, green: 0.50, blue:0, opacity: 0.8))
                
                Text("")
                    .frame(maxWidth: 80, maxHeight: 20, alignment: .leading)
                    .background(Color(red: 1, green: 0.51, blue:0, opacity: 0.8))
            }
            Spacer()
        }
        .padding()
        .frame(minWidth: 150, maxWidth: maxWidth, maxHeight: 120, alignment: .leading)
        .background(Color.orange)
        .cornerRadius(12)
        .shadow(radius: 4)
    }
}

#Preview {
    CaravanParkPlaceholderView()
}
