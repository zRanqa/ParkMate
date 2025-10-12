//
//  LoginScreen.swift
//  a2-s4092185-s4008144
//
//  Created by Jonathan Dummett on 9/10/2025.
//

import SwiftUI
import SwiftData

enum currState {
    case login
    case signup
}

struct LoginScreen: View {
    @Environment(\.modelContext) private var modelContext
    
    @State private var email: String = ""
    @State private var emailValid: Bool = true
    @State private var errorMessage: String = ""
    
    @State private var state: currState = .signup
    @State private var title: String = "Login!"
    @State private var onTap: () -> Void = {}
    @State private var accountPrompt: String = "Don't have an account?"
    @State private var accountButtonLabel: String = "Sign Up!"
    
    @Query private var users: [UserDetails]
    var onNavigate: (AppScreen) -> Void
    
    func login() {
        let status: Status = validateInput(input: email, validateEmail: true)
        emailValid = status.isSuccess
        errorMessage = status.message
        
        if !emailValid { return }
        
        /// check database for login email
        Task {
            let firestoreDetails = try await loadUserDetails(for: email)
            if firestoreDetails == nil {
                withAnimation(.easeIn(duration: 0.2)) {
                    errorMessage = "User not found"
                }
            } else {
                let user = UserDetails(from: firestoreDetails!)
                modelContext.insert(user)
                onNavigate(.home)
            }
        }
    }
    
    func signup() {
        let status: Status = validateInput(input: email, validateEmail: true)
        emailValid = status.isSuccess
        errorMessage = status.message
        
        if !emailValid { return }
        
        Task {
            let firestoreDetails = try await loadUserDetails(for: email)
            if firestoreDetails == nil {
                let user = UserDetails(email: email)
                modelContext.insert(user)
                try await saveUserDetails(user)
                onNavigate(.home)
            } else {
                withAnimation(.easeIn(duration: 0.2)) {
                    errorMessage = "Email already in use"
                }
            }
        }
    }
    
    var body: some View {
        VStack {
            Spacer()
            TitleView(title: "ParkMate", onNavigate: onNavigate, accountButtonVisible: false)
            
            VStack(spacing: 16) {
                /// Input field
                InputBox(
                    placeholder: "example@example.com",
                    input: $email,
                    validInput: $emailValid,
                    showStar: false
                )
                .frame(maxWidth: 300)
                
                /// SimpleButton with fade animation
                if true {
                    SimpleButton(text: title, onTap: onTap)
                        .frame(maxWidth: 300)
                        .opacity(1)
                        .transition(.opacity)
                        .animation(.easeInOut(duration: 0.25), value: title)
                }
                
                Text("Please only use FAKE emails!")
                    .font(.caption)
                    .foregroundColor(.secondary)
            
                /// Error messages
                if !errorMessage.isEmpty {
                    Label {
                        Text(errorMessage)
                            .font(.subheadline)
                            .foregroundColor(.red)
                    } icon: {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.red)
                    }
                    .opacity(errorMessage.isEmpty ? 0 : 1)
                    .transition(.opacity)
                    .animation(.easeInOut(duration: 0.25), value: errorMessage)
                }
                /// animation for prompt switch
                if true {
                    HStack(spacing: 4) {
                        Text(accountPrompt)
                            .font(.subheadline)
                        Button(action: { toggleState() }) {
                            Text(accountButtonLabel)
                                .font(.subheadline)
                                .foregroundStyle(Color.orange)
                        }
                    }
                    .opacity(1)
                    .transition(.opacity)
                    .animation(.easeInOut(duration: 0.25), value: accountPrompt)
                }
            }
            Spacer()
            
        }
        .padding()
        .padding(.bottom, 250)
        .onAppear { toggleState() }
    }
    
    func toggleState() {
        if state == .login {
            state = .signup
            title = "Sign Up!"
            onTap = signup
            accountPrompt = "Already have an account?"
            accountButtonLabel = "Login!"
        }
        else {
            state = .login
            title = "Login!"
            onTap = login
            accountPrompt = "Don't have an account?"
            accountButtonLabel = "Sign Up!"
        }
    }
}

/// SimpleButton replaces ContinueButton
struct SimpleButton: View {
    var text: String
    var onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(text)
                .foregroundColor(.white)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(Color.orange)
                .cornerRadius(8)
                .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
        }
        
    }
}

#Preview {
    LoginScreen(onNavigate: { _ in })
}
