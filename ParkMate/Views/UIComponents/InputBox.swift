//
//  InputBox.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 29/8/2025.
//

import SwiftUI

struct InputBox: View {
    
    var prompt: String = ""
    var placeholder: String = ""
    @Binding var input: String
    @Binding var validInput: Bool
    
    /// Flag to optionally show the mandatory asterisk
    var showStar: Bool = true // default true, so old calls remain unchanged
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                if showStar {
                    Image(systemName: "asterisk.circle.fill")
                        .foregroundStyle(Color.red, Color.white)
                        .padding(.trailing, -4)
                }
                /// Display to the user what they have to input
                Text(prompt)
                    .font(.subheadline)
                    .foregroundColor(.primary)
                
                Spacer()
            }
            .padding(.vertical, 4)
            
            /// The Input text field
            TextField(placeholder, text: $input)
                .font(.subheadline)
                .padding(.vertical, 12)
                .padding(.horizontal, 10)
                .background(validInput ? Color(.systemGray6) : Color(red: 1.0, green: 0.6, blue: 0.6))
                .cornerRadius(8)
                .autocorrectionDisabled(true)
        }
        .padding(.vertical, 4)
    }
}

struct InputBox_Previews: View {
    /// The preview view for the preview, since it has @Bindings
    @State private var inputText = ""
    @State private var validInput = true
    var body: some View {
        VStack {
            InputBox(prompt: "Please enter your name:", placeholder: "Name", input: $inputText, validInput: $validInput)
            InputBox(prompt: "Optional Email:", placeholder: "Email", input: $inputText, validInput: $validInput, showStar: false)
        }
        .padding()
    }
}

#Preview {
    InputBox_Previews()
}
