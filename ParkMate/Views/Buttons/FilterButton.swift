//
//  FilterButton.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 26/8/2025.
//

import SwiftUI

struct FilterButton: View {
    
    var name: String = "[name]"
    var desc: String = "Basketball Court"
    @Binding var isSelected: Bool
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.15)) {
                isSelected.toggle()
            }
        }) {
            HStack {
                Text(desc)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.9)
                    .shadow(color: isSelected ? Color.white.opacity(0.8) : Color.clear, radius: 4, x: 0, y: 0)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .frame(minHeight: 36)
            .background(isSelected ? Color.blue : Color.clear)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray, lineWidth: 2)
            )
            .cornerRadius(12)
            .shadow(radius: isSelected ? 4 : 0)
        }
        .buttonStyle(.plain)
    }
}

struct PreviewFilterButton: View {
    @State private var isSelected = false
    
    var body: some View {
        HStack {
            FilterButton(desc: "Pool", isSelected: $isSelected)
            FilterButton(desc: "Pet Friendly", isSelected: $isSelected)
        }
        .padding()
        .background(Color.black)
    }
}

#Preview {
    PreviewFilterButton()
}
