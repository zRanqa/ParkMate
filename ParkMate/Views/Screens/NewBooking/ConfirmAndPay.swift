//
//  ConfirmAndPay.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 30/8/2025.
//

import SwiftUI
import SwiftData

struct ConfirmAndPay: View {
    
    @Environment(\.modelContext) private var modelContext
    
    @Query private var users: [UserDetails]
    
    var onNavigate: (AppScreen) -> Void
    var caravanPark: CaravanPark
    @State var booking: Booking
    @State private var keyboardHeight: CGFloat = 0
    
    /// All of the input boxes variables that the inputs are stored in,
    /// and the variabled that tell the input boxes whether they are valid
    ///  or not
    @State var errorMessages: [String] = []
    
    @State private var cardholderName: String = ""
    @State private var validCardholderName: Status = Status(isSuccess: true, message: "")
    
    @State private var creditCardNumber: String = ""
    @State private var validCreditCard: Status = Status(isSuccess: true, message: "")
    
    @State private var expiryDate: String = ""
    @State private var validExpiryDate: Status = Status(isSuccess: true, message: "")
    
    @State private var cvv: String = ""
    @State private var validCVV: Status = Status(isSuccess: true, message: "")
    
    @State var bookingDays: Double = 0
    @State var formattedTotalCost: String = ""
    
    func backToConfirmDetails() {
        /// When the back button is pressed, return the booking details confirmation screen
        onNavigate(.bookingConfirmDetails(caravanPark, booking))
    }
    
    func finishBooking() {
        /// If the continue button is pressed, validate the user input and saved the booking
        errorMessages = []
        
        /// Validate all inputs, If the inputs are invalid, they will return an errorMessage,
        /// Which then can be added the a list of error messages to display to the user.
        validCreditCard = validateInput(input: creditCardNumber, validateInt: true, validateCard: true)
        errorMessages = addErrorMessage(message: validCreditCard.message, errorMessages: errorMessages)
        
        validCardholderName = validateInput(input: cardholderName)
        errorMessages = addErrorMessage(message: validCardholderName.message, errorMessages: errorMessages)
        
        validExpiryDate = validateInput(input: expiryDate, validateExpiry: true)
        errorMessages = addErrorMessage(message: validExpiryDate.message, errorMessages: errorMessages)
        
        validCVV = validateInput(input: cvv, validateInt: true, validateCVV: true)
        errorMessages = addErrorMessage(message: validCVV.message, errorMessages: errorMessages)
        
        /// Check if all inputs are valid
        if validCVV.isSuccess && validCardholderName.isSuccess && validCreditCard.isSuccess && validExpiryDate.isSuccess {
            booking.cardNumber = creditCardNumber
            booking.cardCVV = cvv
            booking.cardExpiryDate = expiryDate
            booking.cardHolderName = cardholderName
            /// If all inputs are valid, add the booking to the database
            
            let user = users.first ?? getTestUserDetails()
            saveBooking(booking, email: user.email)
            
            /// and send the user to the accounts page, where they can see their new booking
            onNavigate(.myBookings)
        }
    }
    
    var body: some View {
        let user = users.first ?? getTestUserDetails()
        VStack {
            VStack {
                
                TitleView(title: "Payment", imageName: "dollarsign.circle", onNavigate: onNavigate, accountButtonVisible: false)
                    .padding(.bottom, 20)
                    .padding(.top, 30)
                    .padding(.horizontal, 16)
                
                
                ScrollView {
                    LazyVStack(spacing:10) {
                        /// Display the park details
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
                            }
                            .layoutPriority(1) /// ensures text takes priority
                            .frame(maxWidth: .infinity, alignment: .leading)
                            
                            /// Price box
                            Text("Total $\(formattedTotalCost)")
                                .fontWeight(.semibold)
                                .padding(.vertical, 5)
                                .padding(.horizontal, 12)
                                .background(Color.orange.opacity(1))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                                .fixedSize() /// prevents the box from being squished
                                .padding(.top, 1)
                        }
                        .padding(.bottom, 5)
                        
                        /// Display the input boxes for the card details
                        InputBox(prompt: "Cardholder Name:", placeholder: "Cardholder Name", input: $cardholderName, validInput: $validCardholderName.isSuccess)
                        InputBox(prompt: "Card Number:", placeholder: "Card Number", input: $creditCardNumber, validInput: $validCreditCard.isSuccess)
                        HStack {
                            InputBox(prompt: "Expiry Date:", placeholder: "MM/YY", input: $expiryDate, validInput: $validExpiryDate.isSuccess)
                                .padding(.trailing, 5)
                            InputBox(prompt: "CVV:", placeholder: "CVV", input: $cvv, validInput: $validCVV.isSuccess)
                                .padding(.leading, 5)
                        }
                        Spacer()
                        
                        /// If any of the inputs had an error when validated, display
                        /// That error message.
                        if errorMessages.count > 0 {
                            HStack {
                                ErrorMessage(message: errorMessages[0])
                                Spacer()
                            }
                        }
                        HStack {
                            /// Display the back and continue buttons
                            BackButton(text: "Back",onTap: backToConfirmDetails)
                                .padding(.bottom)
                                .padding(.trailing, 7)
                            Spacer()
                            ContinueButton( text: "Pay & Book!", onTap: finishBooking)
                                .padding(.bottom)
                                .padding(.leading, 7)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, keyboardHeight)
                }
                .onAppear() {
                    /// push the content up when the keyboard appears on the screen
                    NotificationCenter.default.addObserver(forName: UIResponder.keyboardWillShowNotification, object: nil, queue: .main) { notif in
                        if let frame = notif.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
                            keyboardHeight = frame.height / 2 + 20
                        }
                    }
                    NotificationCenter.default.addObserver(forName: UIResponder.keyboardWillHideNotification, object: nil, queue: .main) { _ in
                        keyboardHeight = 0
                    }
                }
                Spacer()
                BottomBar(onNavigate: onNavigate)
                    .padding(.horizontal, 0)
            }
            .edgesIgnoringSafeArea(.bottom)
            .onAppear() {
                /// Autofill the user details to the input boxes
                cardholderName = user.cardHolderName
                creditCardNumber = user.cardNumber
                expiryDate = user.cardExpiryDate
                cvv = user.cardCVV
                
                /// Calculate the total cost of the booking
                /// Init a calendar object that will handle caluclating the difference between 2 dates
                let calendar = Calendar.current
                
                let checkIn = Calendar.current.startOfDay(for: booking.getCheckInDate())
                let checkOut = Calendar.current.startOfDay(for: booking.getCheckOutDate())
                let components = calendar.dateComponents([.day], from: checkIn, to: checkOut)
                /// Set the amount of days to the calendar result
                let bookingDays = components.day ?? 0
                
                /// Format a string that the view can use to display the calculated total cost
                formattedTotalCost = String(format: "%d", Int(bookingDays) * Int(caravanPark.cost))
            }
        }
    }
}
struct ConfirmAndPayPreview: View {
    @State var userDetails: UserDetails = getTestUserDetails()
    var body: some View {
        
        ConfirmAndPay(onNavigate: { _ in }, caravanPark: getTestCaravanPark(), booking: Booking())
            .modelContainer(for: UserDetails.self)
        
    }
}


#Preview {
    ConfirmAndPayPreview()
}
