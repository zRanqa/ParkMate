//
//  DatePicker.swift
//  a1-s4092185-s4008144
//
//  Created by Jonathan Dummett on 30/8/2025.
//

import SwiftUI

/// custom date formatter, just for this class
private var dateFormatter: DateFormatter {
    let formatter = DateFormatter()
    formatter.dateStyle = .medium
    return formatter
}

struct DatePickerView: View {
    @State private var showDatePicker = false
    @Binding var selectedDate: Date
    @Binding var isValid: Bool
    var name: String = "[name]"

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            /// Display the name of the calender
            Text(name)
                .font(.subheadline)

            Button(action: {
                /// Bring the Calender up
                showDatePicker = true
            }) {
                HStack {
                    /// Display the current date as the selected date
                    Text(dateFormatter.string(from: selectedDate))
                        .foregroundColor(.primary)
                        .font(.subheadline)
                    Spacer()
                    /// Image
                    Image(systemName: "calendar")
                        .foregroundColor(.orange)
                    
                }
                /// Create the rounded border
                .padding()
                .background(RoundedRectangle(cornerRadius: 8).stroke(Color.gray))
                .shadow(color: Color.white.opacity(0.8), radius: 4, x: 0, y: 0)
                /// If the calendar is not valid, change the colour
                .background(isValid ? Color.clear : Color(red: 1.0, green: 0.6, blue: 0.6))
            }
        }
        /// When the date is pressed, brung up the calendar
        .sheet(isPresented: $showDatePicker) {
            VStack {
                DatePicker("Select Date", selection: $selectedDate, displayedComponents: [.date])
                    .datePickerStyle(.graphical)
                    .padding()

                Button("Done") {
                    showDatePicker = false
                }
                .padding()
            }
            .presentationDetents([.medium])
        }
    }

}

struct DatePickerView_Preview: View {
    /// Preview function
    @State var date: Date = Date()
    @State var isValid: Bool = true
    var body: some View {
        DatePickerView(selectedDate: $date, isValid: $isValid)
    }
}

#Preview {
    DatePickerView_Preview()
}
