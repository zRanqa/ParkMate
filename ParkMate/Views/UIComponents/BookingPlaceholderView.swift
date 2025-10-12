//
//  BookingView.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 30/8/2025.
//

import SwiftUI

struct BookingPlaceholderView: View {
    
    /// Booking view that displays a single booking to the user
    var body: some View {
        
        HStack {
            VStack(alignment: .leading, spacing: 12) {
                
                Text("")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, minHeight: 50, alignment: .leading)
                    .background(Color(red: 1, green: 0.47, blue:0, opacity: 0.8))
                
                Text("")
                    .fontWeight(.semibold)
                    .frame(maxWidth: 200, minHeight: 30, alignment: .leading)
                    .background(Color(red: 1, green: 0.47, blue:0, opacity: 0.8))
                Text("")
                    .fontWeight(.semibold)
                    .frame(maxWidth: 190, minHeight: 30, alignment: .leading)
                    .background(Color(red: 1, green: 0.47, blue:0, opacity: 0.8))
                
                Text("")
                    .fontWeight(.semibold)
                    .frame(maxWidth: 150, minHeight: 30, alignment: .leading)
                    .background(Color(red: 1, green: 0.47, blue:0, opacity: 0.8))
                
                
                Text("")
                    .fontWeight(.semibold)
                    .frame(maxWidth: 210, minHeight: 30, alignment: .leading)
                    .background(Color(red: 1, green: 0.47, blue:0, opacity: 0.8))
                
                
                Text("")
                    .fontWeight(.semibold)
                    .frame(maxWidth: 190, minHeight: 30, alignment: .leading)
                    .background(Color(red: 1, green: 0.47, blue:0, opacity: 0.8))
                
                
                Text("")
                    .fontWeight(.semibold)
                    .frame(maxWidth: 180, minHeight: 30, alignment: .leading)
                    .background(Color(red: 1, green: 0.47, blue:0, opacity: 0.8))
            }
            .padding()
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.orange.opacity(1))
        .cornerRadius(12)
        .padding(.horizontal, 10)
    }

    
    
    
}

#Preview {
    BookingPlaceholderView()
}
