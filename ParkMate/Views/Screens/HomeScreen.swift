import SwiftUI
import MapKit
import SwiftData

/// RoundedCorner helper to avoid tacky manipulation
struct RoundedCorner: Shape {
    var radius: CGFloat = 0
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct HomeScreen: View {
    var onNavigate: (AppScreen) -> Void
    var onLastScreen: (AppScreen) -> Void
    @State private var caravanParks: [CaravanPark] = []
    @State private var isExpanded: Bool = true
    
    @State private var pinnedLocations: [PinAnnotation] = []
    
    var body: some View {
        GeometryReader { geo in
            
            let sheetDefaultHeight = geo.size.height * 0.75
            let sheetCollapsedOffset = geo.size.height * 0.45
            let sheetOffset = isExpanded ? 0 : sheetCollapsedOffset
            
            ZStack(alignment: .top) {
                
                /// Map code
                MapView(
                    latitude: pinnedLocations.first?.latitude ?? -38.269, /// fallback to first pin
                    longitude: pinnedLocations.first?.longitude ?? 144.518,
                    locationName: "",
                    onMapInteraction: {
                        if isExpanded {
                            withAnimation(.interpolatingSpring(stiffness: 120, damping: 18)) {
                                isExpanded = false
                            }
                        }
                    },
                    pins: $pinnedLocations
                )
                .frame(height: geo.size.height)
                .opacity(isExpanded ? 0.3 : 1.0)
                .animation(.easeInOut(duration: 0.25), value: isExpanded)
                .edgesIgnoringSafeArea(.all)
                
                /// Title bar
                HStack {
                    TitleView(title: "ParkMate", imageName: "tent", onNavigate: onNavigate)
                }
                .padding(.horizontal, 16)
                .padding(.top, 30)
                .zIndex(1)
                
                /// Main Sheet
                VStack(spacing: 0) {
                    
                    /// Chevron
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
                            .accessibilityLabel(isExpanded ? "Collapse sheet" : "Expand sheet")
                    }
                    .padding(.top, 6)
                    .padding(.bottom, 2)
                    
                    /// Properties
                    ScrollView(.vertical, showsIndicators: true) {
                        VStack(alignment: .leading, spacing: 0) {
                            
                            sectionView(icon: "person.3", title: "Community picks!", parks: caravanParks)
                                .padding(.top, 5)
                                .padding(.bottom, 20)
                            
                            sectionView(icon: "wallet.bifold", title: "Get bang for buck", parks: caravanParks)
                                .padding(.bottom, 20)
                            
                            sectionView(icon: "magnifyingglass", title: "Continue browsing", parks: caravanParks)
                            
                            Spacer(minLength: 24)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.bottom, 60)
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
                
                /// Bottom navbar
                VStack {
                    Spacer()
                    BottomBar(onNavigate: onNavigate)
                        .frame(maxWidth: .infinity)
                        .background(Color.black.ignoresSafeArea(edges: .bottom))
                }
                .edgesIgnoringSafeArea(.bottom)
            }
        }
        .onAppear {
            Task {
                caravanParks = await requestCaravanParks(filters: [])
                pinnedLocations = caravanParks.map {
                    PinAnnotation(latitude: $0.lat, longitude: $0.long, title: $0.name)
                }
            }
        }
    }
    
    /// Property listing helper function
    func sectionView(icon: String, title: String, parks: [CaravanPark]) -> some View {
        VStack {
            HStack {
                Image(systemName: icon)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.trailing, -3)
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                Spacer()
            }
            .padding(.leading)
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 16) {
                    if parks.isEmpty {
                        ForEach(0..<10, id: \.self) { index in
                            CaravanParkPlaceholderView()
                        }
                    }
                    ForEach(parks, id: \.name) { park in
                        CaravanParkView(caravanPark: park, onNavigate: onNavigate, onLastScreen: onLastScreen, lastScreen: .home)
                    }
                }
            }
            .padding(.top)
            .padding(.horizontal)
        }
    }
}

#Preview {
    HomeScreen(onNavigate: { _ in }, onLastScreen: { _ in })
}
