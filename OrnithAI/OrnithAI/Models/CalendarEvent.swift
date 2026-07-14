import Foundation

struct CalendarEvent: Identifiable, Codable {
    let id: String
    let title: String
    let startTime: Date
    let endTime: Date
    let location: String?
    let isAllDay: Bool
    let notes: String?
    
    init(id: String = UUID().uuidString, title: String, startTime: Date, endTime: Date, location: String? = nil, isAllDay: Bool = false, notes: String? = nil) {
        self.id = id
        self.title = title
        self.startTime = startTime
        self.endTime = endTime
        self.location = location
        self.isAllDay = isAllDay
        self.notes = notes
    }
}
