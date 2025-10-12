//
//  CurrentBookings.swift
//  a2-s4092185-s4008144
//
//  Created by Jonathan Dummett on 7/10/2025.
//

import SwiftUI
import SwiftData

struct MyBookings: View {
    @Environment(\.modelContext) private var modelContext
    
    @Query private var users: [UserDetails]
    
    var onNavigate: (AppScreen) -> Void
    @State private var allBookings: [Booking] = []
    
    var body: some View {
        VStack {
            
            TitleView(title: "Bookings", imageName: "info.circle.text.page", onNavigate: onNavigate)
                .padding(.top, 30)
                .padding(.horizontal, 16)
            
            HStack {
                Text("Upcoming:")
                    .font(.system(size: 20, weight: .bold, design: .default))
                Spacer()
            }
            .padding(.horizontal, 25)
            .padding(.top, 25)
            .padding(.bottom, 10)
            
            
            /// Display the bookings in a LazyVStack to save memory
            ScrollView(.vertical) {
                LazyVStack(spacing: 20) {
                    
                    if allBookings.isEmpty {
                        
                        ForEach(0..<3, id: \.self) { index in
                            BookingPlaceholderView()
                        }
                    }
                    ForEach(allBookings) { booking in
                        BookingView(booking: booking, onDelete: deleteBooking)
                            .padding(.horizontal,5)
                    }
                    
                    /// THIS IS TESTING, IT ACTUALLY SHOWS SOME BOOKINGS IN THE PREVIEW
                    /// UNCOMMENT IF YOU WANT TO SEE SOME BOOKINGS
                    /// ----
                    ///                      BookingView(booking: getTestBooking())
                    ///                      BookingView(booking: getTestBooking())
                    /// ----
                    Spacer()
                }
            }
            .padding(.horizontal,5)
            BottomBar(onNavigate: onNavigate)
                .padding(.top, -8)
        }
        .onAppear() {
            Task {
                do {
                    let user = users.first ?? getTestUserDetails()
                    let bookings = try await loadAllBookings(for: user.email)
                    DispatchQueue.main.async {
                        self.allBookings = bookings
                    }

                    if let newestBooking = findNewestBooking(bookings: bookings) {
                        syncBookingToAppGroup(booking: newestBooking)
                    }
                } catch {
                    print("Error loading bookings: \(error.localizedDescription)")
                }
                
            }
        }
        .edgesIgnoringSafeArea(.bottom)
    }
    
    func findNewestBooking(bookings: [Booking]) -> Booking? {
        if bookings.isEmpty {
            return nil
        }
        
        var smallest = 0
        for i in 0..<bookings.count {
            if bookings[i].checkInDate! < bookings[smallest].checkInDate! {
                smallest = i
            }
        }
        return bookings[smallest]
    }
    
    
    func deleteBooking() {
        print("delete")
    }
}
struct MyBookingsPreview: View {
    var body: some View {
        
        MyBookings(onNavigate: { _ in })
    }
}


#Preview {
    MyBookingsPreview()
}
