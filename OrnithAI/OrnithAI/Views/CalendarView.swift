import Foundation
import SwiftUI

struct CalendarView: View {
    @EnvironmentObject var calendarService: CalendarService
    @State private var selectedDate: Date = Date()
    @State private var showingAddEvent = false
    @State private var newEventTitle: String = ""
    @State private var newEventDate: Date = Date()
    @State private var newEventLocation: String = ""
    @State private var showingEventDetails: CalendarEvent?
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Date picker
                DatePicker("Datum", selection: $selectedDate, displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .padding()
                
                // Events list
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        if calendarService.events.isEmpty {
                            VStack(spacing: 16) {
                                Image(systemName: "calendar.badge.plus")
                                    .font(.system(size: 50))
                                    .foregroundStyle(.orange)
                                
                                Text("Inga händelser")
                                    .font(.headline)
                                
                                Text("Tryck på + för att lägga till en händelse")
                                    .foregroundStyle(.secondary)
                            }
                            .padding()
                        } else {
                            ForEach(calendarService.events) { event in
                                EventRow(event: event)
                                    .onTapGesture {
                                        showingEventDetails = event
                                    }
                            }
                        }
                    }
                    .padding()
                }
                
                Spacer()
                
                // Add event button
                Button {
                    showingAddEvent = true
                } label: {
                    HStack {
                        Image(systemName: "plus")
                        Text("Lägg till händelse")
                    }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(16)
                }
                .padding()
            }
            .navigationTitle("Kalender")
            .background(Color(.systemBackground))
            .sheet(isPresented: $showingAddEvent) {
                AddEventView(onAdd: { title, date, location in
                    calendarService.addEvent(title: title, date: date, location: location)
                    showingAddEvent = false
                })
            }
            .sheet(item: $showingEventDetails) { event in
                EventDetailView(event: event)
            }
        }
    }
}

struct EventRow: View {
    let event: CalendarEvent
    
    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(event.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                HStack(spacing: 8) {
                    Label(event.startTime.formatted(date: .abbreviated, time: .shortened), systemImage: "clock")
                    if let location = event.location {
                        Label(location, systemImage: "location.fill")
                    }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            if event.isAllDay {
                Text("Heldag")
                    .font(.caption2)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.orange.opacity(0.2))
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }
}

struct AddEventView: View {
    let onAdd: (String, Date, String?) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var title: String = ""
    @State private var date: Date = Date()
    @State private var location: String = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Händelse")) {
                    TextField("Titel", text: $title)
                    DatePicker("Datum", selection: $date, displayedComponents: .date)
                    TextField("Plats", text: $location)
                }
                
                Section {
                    Button("Lägg till") {
                        onAdd(title, date, location.isEmpty ? nil : location)
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
            .navigationTitle("Ny händelse")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Avbryt") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct EventDetailView: View {
    let event: CalendarEvent
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Detaljer")) {
                    Text(event.title)
                    Text(event.startTime.formatted(date: .long, time: .shortened))
                    if let location = event.location {
                        Text(location)
                    }
                    if event.isAllDay {
                        Text("Heldag")
                    }
                }
                
                if let notes = event.notes {
                    Section(header: Text("Anteckningar")) {
                        Text(notes)
                    }
                }
            }
            .navigationTitle("Händelsetill")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Stäng") {
                        dismiss()
                    }
                }
            }
        }
    }
}
