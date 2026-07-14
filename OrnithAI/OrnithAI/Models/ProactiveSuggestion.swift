import Foundation

struct ProactiveSuggestion: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let icon: String
    let action: String
    let timestamp: Date
    let isRead: Bool
    
    init(id: String = UUID().uuidString, title: String, description: String, icon: String, action: String) {
        self.id = id
        self.title = title
        self.description = description
        self.icon = icon
        self.action = action
        self.timestamp = Date()
        self.isRead = false
    }
}
