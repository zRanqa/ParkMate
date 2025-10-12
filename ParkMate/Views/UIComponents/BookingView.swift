//
//  BookingView.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 30/8/2025.
//

import SwiftUI

struct BookingView: View {
    
    var booking: Booking
    var onDelete: () -> Void
    
    @GestureState private var isDetectingGesture = false
    
    /// Booking view that displays a single booking to the user
    var body: some View {
        
        ZStack(alignment: .trailing) {
            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    
                    Text(booking.getCaravanParkName())
                        .font(.title)
                        .fontWeight(.bold)
                        .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
                    
                    HStack {
                        Text("Host(s):")
                            .fontWeight(.semibold)
                        Text(booking.getCaravanParkContact())
                            .font(.body)
                    }
                    
                    HStack {
                        Text("Check-In:")
                            .fontWeight(.semibold)
                        Text(formatDate(date: booking.getCheckInDate()))
                            .font(.body)
                    }
                    
                    HStack {
                        Text("Check-Out:")
                            .fontWeight(.semibold)
                        Text(formatDate(date: booking.getCheckOutDate()))
                            .font(.body)
                    }
                }
                .padding()
                Spacer()
            }
        }
    
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.orange)
        .cornerRadius(12)
        .padding(.horizontal, 10)
    }
    
    
}

#Preview {
    BookingView(booking: getTestBooking(), onDelete: {})
}
