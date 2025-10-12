//
//  NewBookingScreen.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 28/8/2025.
//

import SwiftUI
import MapKit

struct ConfirmParkBooking: View {
    
    var onNavigate: (AppScreen) -> Void
    @Binding var lastScreen: AppScreen
    var caravanPark: CaravanPark
    
    @State var booking: Booking
    
    @State private var isExpanded: Bool = true
    @State var pins: [PinAnnotation] = []
    
    func backToSearch() {
        onNavigate(lastScreen)
    }
    
    func confirmPark() {
        /// When the continue button is pressed continue the booking
        /// Set the chosen caravan park to the new booking
        booking.caravanPark = caravanPark
        onNavigate(.bookingConfirmDetails(caravanPark, booking))
    }
    
    var body: some View {
        GeometryReader { geo in
            
            /// homescreen sizing
            let sheetDefaultHeight = geo.size.height * 0.75
            let sheetCollapsedOffset = geo.size.height * 0.45
            let sheetOffset = isExpanded ? 0 : sheetCollapsedOffset
            
            ZStack(alignment: .top) {
                
                /// Display the location of the caravan park on the map, same map behaviour as home screen
                MapView(
                    latitude: pins.first?.latitude ?? caravanPark.lat,
                    longitude: pins.first?.longitude ?? caravanPark.long,
                    locationName: caravanPark.name,
                    verticalOffset: 0.02,
                    onMapInteraction: {
                        if isExpanded {
                            withAnimation(.interpolatingSpring(stiffness: 120, damping: 18)) {
                                isExpanded = false
                            }
                        }
                    },
                    pins: $pins
                )
                .frame(height: geo.size.height)
                .opacity(isExpanded ? 0.3 : 1.0)
                .animation(.easeInOut(duration: 0.25), value: isExpanded)
                .edgesIgnoringSafeArea(.all)
                
                HStack {
                    TitleView(title: "New Booking", imageName: "calendar.badge.plus", onNavigate: onNavigate)
                }
                .padding(.horizontal, 16)
                .padding(.top, 30)
                .zIndex(1)
                
                /// Sheet
                VStack(spacing: 0) {
                    
                    /// Chevron button
                    Button(action: {
                        withAnimation(.interpolatingSpring(stiffness: 120, damping: 18)) {
                            isExpanded.toggle()
                        }
                    }) {
                        Image(systemName: "chevron.down")
                            .symbolRenderingMode(.hierarchical)
                            .font(.system(size: 36, weight: .heavy))
                            .foregroundColor(.white)
                            .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
                            .frame(width: 64, height: 52)
                            .rotationEffect(.degrees(isExpanded ? 0 : 180))
                            .animation(.interpolatingSpring(stiffness: 120, damping: 18), value: isExpanded)
                            .accessibilityLabel(isExpanded ? "Collapse details" : "Expand details")
                    }
                    .padding(.top, 6)
                    .padding(.bottom, 5)
                    
                    /// Scrollable details
                    ScrollView(.vertical, showsIndicators: true) {
                        VStack(alignment: .leading) {
                            
                            HStack(alignment: .top, spacing: 12) {

                                /// Flexible text
                                VStack(alignment: .leading, spacing: 12) {
                                    /// Title
                                    Text(caravanPark.name)
                                        .fontWeight(.bold)
                                        .font(.title2)
                                        .foregroundColor(.white)
                                        .lineLimit(2)
                                        .fixedSize(horizontal: false, vertical: true) /// text wrap if needed
                                        .padding(.top, 4)

                                    /// Rating + host
                                    VStack(alignment: .leading, spacing: 12) {
                                        getStars(rating: caravanPark.rating)
                                        Text(caravanPark.contact)
                                            .foregroundColor(.white.opacity(0.8))
                                            .font(.subheadline)
                                            .lineLimit(2)
                                            .fixedSize(horizontal: false, vertical: true)
                                    }
                                }
                                .layoutPriority(1) /// ensures text takes priority
                                .frame(maxWidth: .infinity, alignment: .leading)
                                
                                /// Price box
                                Text("$\(caravanPark.cost)/night")
                                    .fontWeight(.semibold)
                                    .padding(.vertical, 5)
                                    .padding(.horizontal, 12)
                                    .background(Color.orange.opacity(1))
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                                    .fixedSize() /// prevents the box from being squished
                                    .padding(.top, 1)
                            }
                            .padding(.bottom, 18)
                            
                            HStack {
                                CaravanParkAttributes(caravanPark: caravanPark)
                                Spacer()
                            }
                            .padding(.bottom, 22)
                            
                            HStack {
                                /// Updated back/cancel button
                                BackButton(onTap: backToSearch)
                                    .padding(.trailing, 5)
                                
                                /// Updated continue button
                                ContinueButton(onTap: confirmPark)
                                    .padding(.leading, 5)
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
                .background(
                    Color.black
                        .opacity(1)
                        .edgesIgnoringSafeArea(.all)
                )
                .cornerRadius(20, corners: [.topLeft, .topRight])
                .shadow(color: Color.black.opacity(0.3), radius: 8, x: 0, y: -2)
                .frame(height: sheetDefaultHeight)
                .frame(maxWidth: .infinity)
                .offset(y: geo.size.height * 0.25 + sheetOffset)
                
                VStack {
                    Spacer()
                    BottomBar(onNavigate: onNavigate)
                        .frame(maxWidth: .infinity)
                        .background(Color.black.ignoresSafeArea(edges: .bottom))
                }
                .edgesIgnoringSafeArea(.bottom)
                .onAppear() {
                    /// just show the current chosen caravan park pin
                    pins = [PinAnnotation(latitude: caravanPark.lat, longitude: caravanPark.long, title: caravanPark.name)]
                }
            }
        }
    }
}

struct PreviewConfirmParkBooking: View {
    @State var lastScreen: AppScreen = .home
    
    var body: some View {
    
        ConfirmParkBooking(onNavigate: { _ in }, lastScreen: $lastScreen, caravanPark: getTestCaravanPark(), booking: Booking())
    }
}

#Preview {
    PreviewConfirmParkBooking()
}
