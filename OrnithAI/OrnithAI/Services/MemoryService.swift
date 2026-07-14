import Foundation

class MemoryService: ObservableObject {
    @Published var memories: [UserMemory] = []
    @Published var preferences: [UserMemory] = []
    @Published var habits: [UserMemory] = []
    @Published var goals: [UserMemory] = []
    
    private let userDefaults = UserDefaults.standard
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    init() {
        loadMemories()
    }
    
    func addMemory(_ memory: UserMemory) {
        memories.append(memory)
        saveMemories()
        categorizeMemories()
    }
    
    func updateMemory(_ memory: UserMemory) {
        if let index = memories.firstIndex(where: { $0.id == memory.id }) {
            memories[index] = memory
            saveMemories()
            categorizeMemories()
        }
    }
    
    func deleteMemory(_ memory: UserMemory) {
        memories.removeAll { $0.id == memory.id }
        saveMemories()
        categorizeMemories()
    }
    
    func getPreferences() -> [UserMemory]? {
        return preferences
    }
    
    func getHabits() -> [UserMemory]? {
        return habits
    }
    
    func getGoals() -> [UserMemory]? {
        return goals
    }
    
    func searchMemories(query: String) -> [UserMemory] {
        let lowercasedQuery = query.lowercased()
        return memories.filter {
            $0.title.lowercased().contains(lowercasedQuery) ||
            $0.content.lowercased().contains(lowercasedQuery)
        }
    }
    
    func toggleFavorite(_ memory: UserMemory) {
        if let index = memories.firstIndex(where: { $0.id == memory.id }) {
            memories[index].isFavorited.toggle()
            saveMemories()
        }
    }
    
    private func categorizeMemories() {
        preferences = memories.filter { $0.category == .preferences }
        habits = memories.filter { $0.category == .habits }
        goals = memories.filter { $0.category == .goals }
    }
    
    private func loadMemories() {
        if let saved = userDefaults.data(forKey: "memories") {
            if let decoded = try? decoder.decode([UserMemory].self, from: saved) {
                memories = decoded
                categorizeMemories()
            }
        }
    }
    
    private func saveMemories() {
        if let encoded = try? encoder.encode(memories) {
            userDefaults.set(encoded, forKey: "memories")
        }
    }
}
