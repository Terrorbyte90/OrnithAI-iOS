import Foundation

struct UserMemory: Identifiable, Codable {
    let id: String
    let title: String
    let content: String
    let category: MemoryCategory
    let importance: ImportanceLevel
    let createdAt: Date
    let updatedAt: Date
    
    var isFavorited: Bool = false
    
    init(id: String = UUID().uuidString, title: String, content: String, category: MemoryCategory, importance: ImportanceLevel) {
        self.id = id
        self.title = title
        self.content = content
        self.category = category
        self.importance = importance
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}

enum MemoryCategory: String, Codable, CaseIterable {
    case preferences = "preferenser"
    case habits = "vanor"
    case goals = "mål"
    case contacts = "kontakter"
    case health = "hälsa"
    case work = "jobb"
    case personal = "personligt"
    
    var icon: String {
        switch self {
        case .preferences: return "heart.fill"
        case .habits: return "checklist"
        case .goals: return "flag.fill"
        case .contacts: return "person.fill"
        case .health: return "heart.text.circle.fill"
        case .work: return "briefcase.fill"
        case .personal: return "person.circle.fill"
        }
    }
}

enum ImportanceLevel: String, Codable, CaseIterable {
    case low = "låg"
    case medium = "medel"
    case high = "hög"
    case critical = "kritisk"
    
    var color: String {
        switch self {
        case .low: return "gray"
        case .medium: return "blue"
        case .high: return "orange"
        case .critical: return "red"
        }
    }
}
