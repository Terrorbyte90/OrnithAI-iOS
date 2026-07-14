import Foundation
import CoreML
import Vision

class AIAssistantService: ObservableObject {
    @Published var suggestions: [ProactiveSuggestion] = []
    @Published var isProcessing: Bool = false
    @Published var conversationHistory: [Message] = []
    @Published var aiResponse: String = ""
    
    private var memoryService: MemoryService
    private let userDefaults = UserDefaults.standard
    
    init(memoryService: MemoryService = MemoryService()) {
        self.memoryService = memoryService
        loadSuggestions()
    }
    
    func checkProactiveSuggestions() {
        let calendar = Calendar.current
        let now = Date()
        let hour = calendar.component(.hour, from: now)
        let weekday = calendar.component(.weekday, from: now)
        
        var newSuggestions: [ProactiveSuggestion] = []
        
        // Check for upcoming meetings
        if hour < 18 {
            newSuggestions.append(ProactiveSuggestion(
                title: "Dagens möten",
                description: "Kolla dina möten för resten av dagen",
                icon: "calendar",
                action: "open_calendar"
            ))
        }
        
        // Morning suggestion
        if hour >= 6 && hour < 12 {
            newSuggestions.append(ProactiveSuggestion(
                title: "God morgon!",
                description: "Planera din dag med AI-assistans",
                icon: "sunrise.fill",
                action: "plan_day"
            ))
        }
        
        // Afternoon suggestion
        if hour >= 12 && hour < 18 {
            newSuggestions.append(ProactiveSuggestion(
                title: "Eftermiddag",
                description: "Sammanfatta vad du har uppnått idag",
                icon: "chart.bar.fill",
                action: "summary"
            ))
        }
        
        // Evening suggestion
        if hour >= 18 {
            newSuggestions.append(ProactiveSuggestion(
                title: "Kväll",
                description: "Utforska nya intressen eller lär dig något nytt",
                icon: "moon.fill",
                action: "explore"
            ))
        }
        
        // Weekend suggestion
        if weekday == 1 || weekday == 7 {
            newSuggestions.append(ProactiveSuggestion(
                title: "Helg",
                description: "Utforska aktiviteter och intressen",
                icon: "star.fill",
                action: "activities"
            ))
        }
        
        // Personalized suggestions based on memory
        if let preferences = memoryService.getPreferences() {
            for pref in preferences.prefix(3) {
                newSuggestions.append(ProactiveSuggestion(
                    title: pref.title,
                    description: pref.content,
                    icon: "heart.fill",
                    action: "view_preference"
                ))
            }
        }
        
        suggestions = newSuggestions
        saveSuggestions()
    }
    
    func processUserInput(_ input: String) async -> String {
        isProcessing = true
        
        // Simulate AI processing
        await Task.sleep(1000000000) // 1 second
        
        let response = generateResponse(input)
        aiResponse = response
        isProcessing = false
        
        // Save to conversation history
        conversationHistory.append(Message(role: .user, content: input, timestamp: Date()))
        conversationHistory.append(Message(role: .assistant, content: response, timestamp: Date()))
        
        return response
    }
    
    private func generateResponse(_ input: String) -> String {
        let lowercasedInput = input.lowercased()
        
        // Check for common patterns
        if lowercasedInput.contains("möten") || lowercasedInput.contains("kalender") {
            return "Jag har hittat dina möten. Vill du att jag ska sammanfatta din dag?"
        } else if lowercasedInput.contains("väder") {
            return "Vill du att jag visar vädret för din ort?"
        } else if lowercasedInput.contains("påminnelse") || lowercasedInput.contains("påmina") {
            return "Jag kan hjälpa dig att sätta påminnelser. Vad vill du bli påmind om?"
        } else {
            return "Jag kan hjälpa dig med många saker. Berätta mer om vad du behöver."
        }
    }
    
    func getGreeting() -> String {
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: Date())
        
        switch hour {
        case 5..<12:
            return "God morgon!"
        case 12..<18:
            return "God eftermiddag!"
        case 18..<22:
            return "God kväll!"
        default:
            return "Hej!"
        }
    }
    
    func getContextualMessage() -> String {
        let calendar = Calendar.current
        let weekday = calendar.component(.weekday, from: Date())
        
        if weekday == 1 || weekday == 7 {
            return "Ha en underbar helg!"
        } else {
            return "Låt oss göra dagen produktiv!"
        }
    }
    
    private func loadSuggestions() {
        if let saved = userDefaults.data(forKey: "proactiveSuggestions") {
            if let decoded = try? JSONDecoder().decode([ProactiveSuggestion].self, from: saved) {
                suggestions = decoded
            }
        }
    }
    
    private func saveSuggestions() {
        if let encoded = try? JSONEncoder().encode(suggestions) {
            userDefaults.set(encoded, forKey: "proactiveSuggestions")
        }
    }
}

struct Message: Identifiable, Codable {
    let id: String = UUID().uuidString
    let role: MessageRole
    let content: String
    let timestamp: Date
}

enum MessageRole: String, Codable {
    case user
    case assistant
}
