//
//  FilterButton.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 26/8/2025.
//

import SwiftUI

struct FilterPlaceholderView: View {
    
    var body: some View {
        HStack {
            Text("")
                .frame(width: 80, height: 14)
                .background(Color.white.opacity(0.3))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .frame(minHeight: 36)
        .background(Color.clear)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray, lineWidth: 2)
        )
        .cornerRadius(12)
    }
}

struct PreviewFilterPlaceholderView: View {
    var body: some View {
        HStack {
            FilterPlaceholderView()
            FilterPlaceholderView()
        }
        .padding()
        .background(Color.black)
    }
}

#Preview {
    PreviewFilterPlaceholderView()
}
