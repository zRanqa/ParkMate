//
//  ContentView.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 23/8/2025.
//

import SwiftUI
import SwiftData
import Combine

struct AccountScreen: View {
    @Environment(\.modelContext) private var modelContext
    
    @Query private var users: [UserDetails]
    @State private var tempUser: UserDetails = UserDetails()
    @State var forceTrue = true
    
    @State private var validFirstName: Status = Status(isSuccess: true, message: "")
    @State private var validLastName: Status = Status(isSuccess: true, message: "")
    @State private var validAddress: Status = Status(isSuccess: true, message: "")
    @State private var validPostcode: Status = Status(isSuccess: true, message: "")
    @State private var validCardholderName: Status = Status(isSuccess: true, message: "")
    @State private var validCreditCard: Status = Status(isSuccess: true, message: "")
    @State private var validExpiryDate: Status = Status(isSuccess: true, message: "")
    @State private var validCVV: Status = Status(isSuccess: true, message: "")
    
    @State var errorMessages: [String] = []
    @State var successMessage: Bool = false
    
    @State private var keyboardHeight: CGFloat = 0
    
    var onNavigate: (AppScreen) -> Void
    
    var body: some View {
        let user = users.first ?? getTestUserDetails()
        
        VStack(spacing: 0) {
            ZStack(alignment: .bottom) {
                VStack(spacing: 0) {
                    TitleView(title: "Manage Account", imageName: "person.circle", onNavigate: onNavigate, accountButtonVisible: false)
                        .padding(.top, 30)
                        .padding(.horizontal, 16)
                        .padding(.bottom, 20)
                    
                    ScrollView {
                        VStack() {
                            HStack {
                                Text("Your Details:")
                                    .font(.system(size: 20, weight: .bold, design: .default))
                                    .padding(.bottom, 10)
                                    .padding(.top, 20)
                                    .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
                                Spacer()
                            }
                            
                            /// The custom input boxes to handle user input
                            /// Bind these input boxes to the userDetails, that will autofill next time
                            ///  the user trys to create a booking, The force true is so that the inputs
                            ///  stay gray.
                            InputBox(prompt: "Given Name:", placeholder: "Name", input: $tempUser.firstName, validInput: $validFirstName.isSuccess)
                            InputBox(prompt: "Last Name:", placeholder: "Name", input: $tempUser.lastName, validInput: $validLastName.isSuccess)
                            
                            HStack {
                                Text("Email Address (This CANNOT be changed):")
                                    .font(.subheadline)
                                Spacer()
                            }
                            .padding(.vertical, 4)
                            
                            HStack {
                                Text(user.email)
                                    .foregroundColor(.secondary)
                                    .padding(.vertical, 12)
                                    .padding(.horizontal, 10)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(8)
                            }
                            .padding(.vertical, 4)
                            
                            InputBox(prompt: "Postal Address:", placeholder: "Postal Address", input: $tempUser.address, validInput: $validAddress.isSuccess)
                            InputBox(prompt: "Postcode:", placeholder: "Postcode", input: $tempUser.postcode, validInput: $validPostcode.isSuccess)
                            
                            HStack {
                                Text("Payment Details:")
                                    .font(.system(size: 20, weight: .bold, design: .default))
                                    .padding(.top, 40)
                                    .padding(.bottom, 10)
                                    .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
                                Spacer()
                            }
                            
                            InputBox(prompt: "Cardholder Name:", placeholder: "Cardholder Name", input: $tempUser.cardHolderName, validInput: $validCardholderName.isSuccess)
                            InputBox(prompt: "Card Number:", placeholder: "Card Number", input: $tempUser.cardNumber, validInput: $validCreditCard.isSuccess)
                            
                            HStack {
                                InputBox(prompt: "Expiry Date:", placeholder: "MM/YY", input: $tempUser.cardExpiryDate, validInput: $validExpiryDate.isSuccess)
                                    .padding(.trailing, 5)
                                InputBox(prompt: "CVV:", placeholder: "CVV", input: $tempUser.cardCVV, validInput: $validCVV.isSuccess)
                                    .padding(.leading, 5)
                            }
                            
                            if successMessage {
                                Text("Successfuly Updated Account!")
                                    .foregroundColor(.green)
                                    .padding(.horizontal, 8)
                                    .padding(.top, 20)
                                    .cornerRadius(6)
                                    .padding(.bottom, 10)
                            }
                            
                            if !errorMessages.isEmpty {
                                ErrorMessage(message: errorMessages.first!)
                            }
                            
                            VStack(spacing: 20) {
                                /// Green Save Button
                                Button(action: {
                                    if validateInputs() {
                                        withAnimation {
                                            successMessage = true
                                        }
                                        updateUser(user)
                                        
                                        /// Automatically hide the message after 5 seconds with fade-out
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                                            withAnimation {
                                                successMessage = false
                                            }
                                        }
                                    } else {
                                        withAnimation {
                                            successMessage = false
                                        }
                                    }
                                }) {
                                    Text("Save Details")
                                        .foregroundColor(.white)
                                        .font(.system(size: 16, weight: .semibold))
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.green)
                                        .cornerRadius(8)
                                        .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
                                }
                                
                                /// Red Logout Button
                                Button(action: {
                                    logout()
                                }) {
                                    Text("Logout")
                                        .foregroundColor(.white)
                                        .font(.system(size: 16, weight: .semibold))
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.red)
                                        .cornerRadius(8)
                                        .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
                                }
                            }
                            .padding(.top, 20)
                            .padding(.bottom, 120)
                        }
                        .padding(.horizontal, 10)
                        .padding(.bottom, keyboardHeight) /// move up with keyboard
                        .animation(.easeOut(duration: 0.25), value: keyboardHeight)
                    }
                    .scrollIndicators(.visible)
                }
                .padding(.horizontal, 9)
                
                /// Fixed BottomBar
                BottomBar(onNavigate: onNavigate)
                    .frame(maxWidth: .infinity)
                    .background(Color.black)
                    .ignoresSafeArea(edges: .bottom)
            }
            .onAppear() {
                loadUserData(user)
            }
            .onReceive(Publishers.keyboardHeight) { height in
                keyboardHeight = height
            }
            .edgesIgnoringSafeArea(.bottom)
        }
    }
    
    func validateInputs() -> Bool {
        errorMessages = []
        
        validFirstName = validateInput(input: tempUser.firstName)
        errorMessages = addErrorMessage(message: validFirstName.message, errorMessages: errorMessages)
        
        validLastName = validateInput(input: tempUser.lastName)
        errorMessages = addErrorMessage(message: validLastName.message, errorMessages: errorMessages)
        
        validAddress = validateInput(input: tempUser.address)
        errorMessages = addErrorMessage(message: validAddress.message, errorMessages: errorMessages)
        
        validPostcode = validateInput(input: tempUser.postcode, validateInt: true, validatePostcode: true)
        errorMessages = addErrorMessage(message: validPostcode.message, errorMessages: errorMessages)
        
        validCreditCard = validateInput(input: tempUser.cardNumber, validateInt: true, validateCard: true)
        errorMessages = addErrorMessage(message: validCreditCard.message, errorMessages: errorMessages)
        
        validCardholderName = validateInput(input: tempUser.cardHolderName)
        errorMessages = addErrorMessage(message: validCardholderName.message, errorMessages: errorMessages)
        
        validExpiryDate = validateInput(input: tempUser.cardExpiryDate, validateExpiry: true)
        errorMessages = addErrorMessage(message: validExpiryDate.message, errorMessages: errorMessages)
        
        validCVV = validateInput(input: tempUser.cardCVV, validateInt: true, validateCVV: true)
        errorMessages = addErrorMessage(message: validCVV.message, errorMessages: errorMessages)
        
        /// Check if all field are valid
        return validFirstName.isSuccess && validLastName.isSuccess && validAddress.isSuccess &&  validPostcode.isSuccess && validCVV.isSuccess && validCardholderName.isSuccess && validCreditCard.isSuccess && validExpiryDate.isSuccess
    }
    
    func loadUserData(_ user: UserDetails) {
        tempUser.firstName = user.firstName
        tempUser.lastName = user.lastName
        tempUser.email = user.email
        tempUser.address = user.address
        tempUser.postcode = user.postcode
        tempUser.cardHolderName = user.cardHolderName
        tempUser.cardNumber = user.cardNumber
        tempUser.cardExpiryDate = user.cardExpiryDate
        tempUser.cardCVV = user.cardCVV
    }
    
    func updateUser(_ user: UserDetails) {
        user.firstName = tempUser.firstName
        user.lastName = tempUser.lastName
        user.email = tempUser.email
        user.address = tempUser.address
        user.postcode = tempUser.postcode
        user.cardHolderName = tempUser.cardHolderName
        user.cardNumber = tempUser.cardNumber
        user.cardExpiryDate = tempUser.cardExpiryDate
        user.cardCVV = tempUser.cardCVV
        
        Task {
            try await saveUserDetails(user)
        }
    }
    
    func logout() {
        if let user = users.first {
            modelContext.delete(user)
            try? modelContext.save()
            onNavigate(.login)
        } else {
            print("No user to delete")
        }
    }
}

/// AI: Publisher for keyboard height
extension Publishers {
    static var keyboardHeight: AnyPublisher<CGFloat, Never> {
        let willShow = NotificationCenter.default
            .publisher(for: UIResponder.keyboardWillShowNotification)
            .map { notification in
                (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect)?.height ?? 0
            }

        let willHide = NotificationCenter.default
            .publisher(for: UIResponder.keyboardWillHideNotification)
            .map { _ in CGFloat(0) }

        return MergeMany(willShow, willHide)
            .eraseToAnyPublisher()
    }
}


struct AccountScreenPreview: View {
    @State var userDetails: UserDetails = getTestUserDetails()
    var body: some View {
        
        AccountScreen(onNavigate: { _ in })
            .modelContainer(for: UserDetails.self)
    }
}

#Preview {
    AccountScreenPreview()
}
