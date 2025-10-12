//
//  SearchButton.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 28/8/2025.
//

import SwiftUI

struct ContinueButton: View {
    var text = "Continue"
    let onTap: () -> Void
    @State private var isGreen = true
    
    var body: some View {
        Button(action: {
            /// Flash gray for feedback, then back to green
            isGreen = false
            Timer.scheduledTimer(withTimeInterval: 0, repeats: false) { _ in
                isGreen = true
            }
            onTap()
        }) {
            HStack {
                Spacer()
                Text(text)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                Spacer()
            }
            .frame(maxWidth: .infinity, minHeight: 50) /// full width like AccountScreen buttons
            .background(isGreen ? Color.green : Color.gray)
            .cornerRadius(8) /// match AccountScreen
            .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
        }
        
        /// The color flashing to make button press visual.
        .animation(.linear(duration: isGreen ? 0.2 : 0), value: isGreen)
    }
}

#Preview {
    ContinueButton(onTap: {})
}
