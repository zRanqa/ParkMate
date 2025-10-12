//
//  ParkMateWidget.swift
//  ParkMateWidget
//
//  Created by Jonathan Dummett on 9/10/2025.
//

import WidgetKit
import SwiftUI

struct Provider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: ConfigurationAppIntent(), booking: getBookingFromAppGroup() ?? getTestBooking())
    }

    func snapshot(for configuration: ConfigurationAppIntent, in context: Context) async -> SimpleEntry {
        SimpleEntry(date: Date(), configuration: configuration, booking: getBookingFromAppGroup() ?? getTestBooking())
    }
    
    func timeline(for configuration: ConfigurationAppIntent, in context: Context) async -> Timeline<SimpleEntry> {
        var entries: [SimpleEntry] = []

        // Generate a timeline consisting of five entries an hour apart, starting from the current date.
        let currentDate = Date()
        for hourOffset in 0 ..< 5 {
            let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate)!
            let entry = SimpleEntry(date: entryDate, configuration: configuration, booking: getBookingFromAppGroup() ?? getTestBooking())
            entries.append(entry)
        }
        
        // To make it update every 15 minutes
        let nextUpdateDate = Calendar.current.date(byAdding: .minute, value: 15, to: currentDate)!
        return Timeline(entries: entries, policy: .after(nextUpdateDate))
    }
}
	

struct SimpleEntry: TimelineEntry {
    let date: Date
    let configuration: ConfigurationAppIntent
    let booking: Booking
}

struct ParkMateWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        Text("Upcoming Holiday:").font(.caption).fontWeight(.bold)
        VStack(alignment: .leading) {
            Text(entry.booking.caravanPark!.name).font(.caption).fontWeight(.bold)
                .padding(.bottom, 5)
                
            HStack {
                Text("Check-In Date:").font(.caption).fontWeight(.semibold)
            }
            Text(formatDate(date: entry.booking.checkInDate!)).font(.caption)
            
            Text("Check-Out Date:").font(.caption).fontWeight(.semibold)
            Text(formatDate(date: entry.booking.checkOutDate!)).font(.caption)
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(10)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(5)
        
    }
}

struct ParkMateWidget: Widget {
    let kind: String = "ParkMateWidget"
    

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: ConfigurationAppIntent.self, provider: Provider()) { entry in
            ParkMateWidgetEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
    }
}

extension ConfigurationAppIntent {
    fileprivate static var smiley: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "😀"
        return intent
    }
    
    fileprivate static var starEyes: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "🤩"
        return intent
    }
}

#Preview(as: .systemSmall) {
    ParkMateWidget()
} timeline: {
    SimpleEntry(date: .now, configuration: .smiley, booking: getTestBooking())
    SimpleEntry(date: .now, configuration: .starEyes, booking: getTestBooking())
}
