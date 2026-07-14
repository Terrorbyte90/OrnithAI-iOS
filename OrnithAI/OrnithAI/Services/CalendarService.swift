import Foundation
import EventKit

class CalendarService: ObservableObject {
    @Published var events: [CalendarEvent] = []
    @Published var todayEvents: [CalendarEvent] = []
    @Published var weekEvents: [CalendarEvent] = []
    @Published var isAuthorized: Bool = false
    
    private let eventStore = EKEventStore()
    
    init() {
        requestAccess()
        loadEvents()
    }
    
    private func requestAccess() {
        let status = EKEventStore.authorizationStatus(for: .event)
        switch status {
        case .authorized, .fullAccess:
            isAuthorized = true
        case .denied, .restricted:
            isAuthorized = false
        case .notDetermined:
            eventStore.requestFullAccessToEvents { [weak self] granted, error in
                DispatchQueue.main.async {
                    self?.isAuthorized = granted
                }
            }
        @unknown default:
            break
        }
    }
    
    func loadEvents() {
        guard isAuthorized else { return }
        
        let calendar = Calendar.current
        let now = Date()
        let startOfDay = calendar.startOfDay(for: now)
        let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay)!
        let startOfWeek = calendar.date(byAdding: .day, value: -Int(calendar.component(.weekday, from: now) - 1), to: now)!
        let endOfWeek = calendar.date(byAdding: .day, value: 7, to: startOfWeek)!
        
        let predicate = eventStore.predicateForEvents(withStart: startOfDay, end: endOfDay, calendars: nil)
        let todayEventList = eventStore.events(matching: predicate)
        todayEvents = convertEvents(todayEventList)
        
        let weekPredicate = eventStore.predicateForEvents(withStart: startOfWeek, end: endOfWeek, calendars: nil)
        let weekEventList = eventStore.events(matching: weekPredicate)
        weekEvents = convertEvents(weekEventList)
    }
    
    func addEvent(title: String, date: Date, location: String? = nil, notes: String? = nil) {
        guard isAuthorized else { return }
        
        let event = EKEvent(eventStore: eventStore)
        event.title = title
        event.startDate = date
        event.endDate = calendar.date(byAdding: .hour, value: 1, to: date)!
        event.calendar = eventStore.defaultCalendarForNewEvents
        event.location = location
        event.notes = notes
        
        do {
            try eventStore.save(event, span: .thisEvent)
            loadEvents()
        } catch {
            print("Error saving event: \(error)")
        }
    }
    
    func deleteEvent(event: CalendarEvent) {
        guard isAuthorized else { return }
        
        if let ekEvent = eventStore.event(withIdentifier: event.id) {
            do {
                try eventStore.delete(ekEvent, span: .thisEvent)
                loadEvents()
            } catch {
                print("Error deleting event: \(error)")
            }
        }
    }
    
    private func convertEvents(_ ekEvents: [EKEvent]) -> [CalendarEvent] {
        return ekEvents.map { ekEvent in
            CalendarEvent(
                id: ekEvent.eventIdentifier,
                title: ekEvent.title ?? "Otydlig händelse",
                startTime: ekEvent.startDate,
                endTime: ekEvent.endDate,
                location: ekEvent.location?.description,
                isAllDay: ekEvent.isAllDay,
                notes: ekEvent.notes
            )
        }
    }
}
