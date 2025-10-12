//
//  TitleView.swift
//  a2-s4092185-s4008144
//
//  Created by Jonathan Dummett on 7/10/2025.
//

import SwiftUI

struct TitleView: View {
    var title: String = "ParkMate"
    var imageName: String = "tent"
    var onNavigate: (AppScreen) -> Void
    var accountButtonVisible: Bool = true
    
    var body: some View {
        HStack {
            /// Left side: logo + text
            HStack(spacing: 8) {
                Image(systemName: imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 36, height: 36)
                    .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
                Text(title)
                    .fontWeight(.bold)
                    .font(.largeTitle)
                    .shadow(color: Color.white.opacity(0.8), radius: 2, x: 0, y: 0)
            }
            /// Center the logo + text if there’s no account button
            if accountButtonVisible {
                Spacer()
                /// Right side: account button
                Button(action: {
                    onNavigate(.account)
                }) {
                    Image(systemName: "person.circle")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 36, height: 36)
                        .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0) // match logo glow
                }
            }
        }
        .foregroundColor(Color(.label))
        .padding(.horizontal, 16)

    }
}

struct TitleViewPreview: View {
    var body: some View {
        /// Centered logo + text
        VStack(spacing: 40) {
            TitleView(onNavigate: { _ in }, accountButtonVisible: false)
            /// Normal with account button
            TitleView(onNavigate: { _ in }, accountButtonVisible: true)
        }
    }
}

#Preview {
    TitleViewPreview()
}
