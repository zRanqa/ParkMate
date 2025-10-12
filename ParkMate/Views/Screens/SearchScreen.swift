//
//  SearchScreen.swift
//

import SwiftUI

struct SearchScreen: View {
    
    var onNavigate: (AppScreen) -> Void
    var onLastScreen: (AppScreen) -> Void
    @State private var caravanParks: [CaravanPark] = []
    @State private var filters: [Filter] = []
    
    private let horizontalPadding: CGFloat = 16
    
    var body: some View {
        ZStack(alignment: .bottom) {
            
            VStack(spacing: 0) {
                /// Fixed header
                VStack(spacing: 30) {
                    TitleView(title: "Filter Search", imageName: "magnifyingglass", onNavigate: onNavigate)
                        .padding(.top, 30)
                        .padding(.horizontal, horizontalPadding)
                    
                    /// Filters
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            if filters.isEmpty {
                                ForEach(0..<10, id: \.self) { index in
                                    FilterPlaceholderView()
                                }
                            }
                            ForEach(filters.indices, id: \.self) { index in
                                FilterButton(
                                    name: filters[index].name,
                                    desc: filters[index].desc,
                                    isSelected: $filters[index].isSelected
                                )
                                .onChange(of: filters[index].isSelected) { _, _ in
                                    Task {
                                        /// Animation to move selected filters to the front smoothly
                                        withAnimation(.easeInOut(duration: 0.3)) {
                                            filters.sort { $0.isSelected && !$1.isSelected }
                                        }
                                        /// Fetch updated caravan parks
                                        caravanParks = await requestCaravanParks(filters: filters)
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal, horizontalPadding)
                    
                }
                .background(Color.black)
                .zIndex(1)
                .padding(.bottom, 22)
                
                /// Scrollable content
                ScrollView {
                    LazyVStack(spacing: 16) {
                        if caravanParks.isEmpty {
                            ForEach(0..<10, id: \.self) { index in
                                CaravanParkPlaceholderView(maxWidth: .infinity)
                            }
                        }
                        ForEach(caravanParks, id: \.name) { caravanPark in
                            CaravanParkView(caravanPark: caravanPark, onNavigate: onNavigate, onLastScreen: onLastScreen, lastScreen: .search)
                        }
                    }
                    .padding(.horizontal, horizontalPadding)
                    .padding(.bottom, 120)
                }
            }
            
            /// Bottom bar
            BottomBar(onNavigate: onNavigate)
        }
        .edgesIgnoringSafeArea(.bottom)
        .onAppear {
            Task {
                filters = await requestFilters()
                caravanParks = await requestCaravanParks(filters: filters)
            }
        }
    }
}

#Preview {
    SearchScreen(onNavigate: { _ in }, onLastScreen: { _ in })
}
