//
//  ConfirmDetails.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 29/8/2025.
//

import SwiftUI
import SwiftData

struct ConfirmDetails: View {
    @Environment(\.modelContext) private var modelContext
    
    var onNavigate: (AppScreen) -> Void
    var caravanPark: CaravanPark
    
    @Query private var users: [UserDetails]
     
    @State var booking: Booking
    @State var errorMessages: [String] = []
    @State private var keyboardHeight: CGFloat = 0

    /// All of the input boxes variables that the inputs are stored in,
    ///  and the variabled that tell the input boxes whether they are valid
    ///  or not
    @State private var firstName: String = ""
    @State private var validFirstName: Status = Status(isSuccess: true, message: "")
    
    @State private var lastName: String = ""
    @State private var validLastName: Status = Status(isSuccess: true, message: "")
    
    @State private var email: String = ""
    @State private var validEmail: Status = Status(isSuccess: true, message: "")
    
    @State private var address: String = ""
    @State private var validAddress: Status = Status(isSuccess: true, message: "")
    
    @State private var postcode: String = ""
    @State private var validPostcode: Status = Status(isSuccess: true, message: "")
    
    @State private var checkInDate = Date()
    @State private var validCheckInDate: Status = Status(isSuccess: true, message: "")
    
    @State private var checkoutDate = Calendar.current.date(byAdding: .day, value: 1, to: Date())!
    @State private var validCheckOutDate: Status = Status(isSuccess: true, message: "")
    
    
    func backToSearch() {
        /// When the back button is pressed, go back to the confirm park screen
        onNavigate(.bookingConfirmPark(caravanPark, booking))
    }
    
    func confirmBooking() {
        /// When the continue button is pressed, validate the user inputs, and then continue
        /// to the Confirm and Pay screen
        errorMessages = []
        
        /// Validate Dates
        let validDates = checkInDate < checkoutDate
        validCheckInDate = Status(isSuccess: validDates, message: "")
        validCheckOutDate = Status(isSuccess: validDates, message: "")
        if !validDates {
            errorMessages.append("Checkout date must be after check in date")
        }
        
        /// Validate all inputs, If the inputs are invalid, they will return an errorMessage,
        /// Which then can be added the a list of error messages to display to the user.
        validFirstName = validateInput(input: firstName)
        errorMessages = addErrorMessage(message: validFirstName.message, errorMessages: errorMessages)
        validLastName = validateInput(input: lastName)
        errorMessages = addErrorMessage(message: validLastName.message, errorMessages: errorMessages)
        validAddress = validateInput(input: address)
        errorMessages = addErrorMessage(message: validAddress.message, errorMessages: errorMessages)
        validEmail = validateInput(input: email, validateEmail: true)
        errorMessages = addErrorMessage(message: validEmail.message, errorMessages: errorMessages)
        validPostcode = validateInput(input: postcode, validateInt: true, validatePostcode: true)
        errorMessages = addErrorMessage(message: validPostcode.message, errorMessages: errorMessages)
        
        /// Check if all field are valid
        if validFirstName.isSuccess && validLastName.isSuccess && validAddress.isSuccess && validEmail.isSuccess && validPostcode.isSuccess && validDates {
            booking.firstName = firstName
            booking.lastName = lastName
            booking.address = address
            booking.email = email
            booking.postcode = postcode
            booking.checkInDate = checkInDate
            booking.checkOutDate = checkoutDate
            
            /// IF all inputs are valid, continue on to the Confirm and Pay screen
            onNavigate(.bookingConfirmAndPay(caravanPark, booking))
        }
        
    }
    
    var body: some View {
        let user = users.first ?? getTestUserDetails()
        VStack {
            
            TitleView(title: "Confirm Details", imageName: "calendar.badge.plus", onNavigate: onNavigate, accountButtonVisible: false)
                .padding(.top, 30)
                .padding(.bottom, 25)
                .padding(.horizontal, 16)
            
            ScrollView {
                VStack {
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
                        Text("$\(caravanPark.cost)/night")
                            .fontWeight(.semibold)
                            .padding(.vertical, 5)
                            .padding(.horizontal, 12)
                            .background(Color.orange.opacity(1))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                            .fixedSize() /// prevents the box from being squished
                            .padding(.top, 1)
                    }
                    .padding(.bottom, 25)
                    /// Display the date pickers
                    HStack {
                        /// Date pickers
                        DatePickerView(selectedDate: $checkInDate, isValid: $validCheckInDate.isSuccess, name: "Check-In Date:")
                            .padding(.trailing, 5)
                        DatePickerView(selectedDate: $checkoutDate, isValid: $validCheckOutDate.isSuccess, name: "Checkout Date:")
                            .padding(.leading, 5)
                        
                    }
                    
                    /// The custom input views handling for the user input
                    InputBox(prompt: "Given Name:", placeholder: "Name", input: $firstName, validInput: $validFirstName.isSuccess)
                    InputBox(prompt: "Last Name", placeholder: "Name", input: $lastName, validInput: $validLastName.isSuccess)
                    InputBox(prompt: "Email Address:", placeholder: "example@example.com", input: $email, validInput: $validEmail.isSuccess)
                    InputBox(prompt: "Postal Address:", placeholder: "Postal Address", input: $address, validInput: $validAddress.isSuccess)
                    InputBox(prompt: "Postcode:", placeholder: "Postcode", input: $postcode, validInput: $validPostcode.isSuccess)
                        .padding(.bottom, 15)
                    
                    /// If any of the inputs had an error when validated, display
                    /// That error message.
                    if errorMessages.count > 0 {
                        HStack {
                            ErrorMessage(message: errorMessages[0])
                            Spacer()
                        }
                    }
                    /// The back and continue buttons
                    HStack {
                        BackButton(text: "Back", onTap: backToSearch)
                            .padding(.bottom)
                            .padding(.trailing, 5)
                        Spacer()
                        ContinueButton(onTap: confirmBooking)
                            .padding(.bottom)
                            .padding(.leading, 5)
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
                .padding(.top, -8)
        }
        /// Autofill the user inputs with the userDetails
        .onAppear {
            firstName = user.firstName
            lastName = user.lastName
            email = user.email
            address = user.address
            postcode = user.postcode
        }
        .edgesIgnoringSafeArea(.bottom)
    }
}

#Preview {
    ConfirmDetails(onNavigate: { _ in }, caravanPark: getTestCaravanPark(), booking: Booking())
        .modelContainer(for: UserDetails.self)
}
